package com.example.bevco_app

import android.content.Context
import android.graphics.Color
import android.hardware.usb.UsbManager
import android.util.Log
import com.kioskworldline.com.PrintCmd
import com.kioskworldline.com.UsbDriver
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel

class PrinterPlugin(
    private val context: Context
) : MethodChannel.MethodCallHandler {

    private var usbDriver: UsbDriver? = null

    init {
        usbDriver = UsbDriver(
            context.getSystemService(
                Context.USB_SERVICE
            ) as UsbManager,
            context
        )
    }

    override fun onMethodCall(
        call: MethodCall,
        result: MethodChannel.Result
    ) {

        when (call.method) {

            "connect" -> {

                val connected =
                    usbDriver?.openUsbDevice() ?: false

                result.success(connected)
            }

            "printText" -> {

                val text =
                    call.argument<String>("text") ?: ""

                usbDriver?.write(
                    PrintCmd.SetClean()
                )

                usbDriver?.write(
                    PrintCmd.PrintString(
                        text,
                        0
                    )
                )

                usbDriver?.write(
                    PrintCmd.PrintFeedline(2)
                )

                result.success(true)
            }

            "cutPaper" -> {

                usbDriver?.write(
                    PrintCmd.PrintCutpaper(0)
                )

                result.success(true)
            }

            "printReceiptImage" -> {
                val width = call.argument<Int>("width") ?: 0
                val dots = call.argument<ByteArray>("dots")
                val bands = call.argument<List<Int>>("bands")

                result.success(
                    dots != null && bands != null && printReceiptImage(width, dots, bands)
                )
            }

            else -> result.notImplemented()
        }
    }

    private fun send(bytes: ByteArray?): Boolean =
        bytes != null && (usbDriver?.write(bytes) ?: -1) >= 0

    // Prints the receipt drawn in Dart (lib/receipt_image.dart). dots holds one
    // byte per dot, 1 = black; bands are the heights of the pieces to send.
    private fun printReceiptImage(width: Int, dots: ByteArray, bands: List<Int>): Boolean {
        if (width <= 0 || bands.sum() * width != dots.size) return false

        // Convert everything first so a failure never leaves half a receipt.
        var offset = 0
        val images = bands.map { height ->
            val start = offset
            offset += width * height
            val pixels = IntArray(width * height) {
                if (dots[start + it].toInt() == 1) Color.BLACK else Color.WHITE
            }
            PrintCmd.PrintBitmap(pixels, width, height, 0) ?: run {
                Log.e("PrinterPlugin", "PrintBitmap failed (${width}x$height)")
                return false
            }
        }

        if (!send(PrintCmd.SetClean()) || !send(PrintCmd.SetAlignment(0))) return false
        val printed = images.all { send(it) }
        // Feed and cut even after a failure so the next bill starts clean.
        val cut = send(PrintCmd.PrintFeedline(4)) && send(PrintCmd.PrintCutpaper(0))
        return printed && cut
    }
}
