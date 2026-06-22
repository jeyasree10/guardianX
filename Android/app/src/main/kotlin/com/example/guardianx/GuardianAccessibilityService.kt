package com.example.guardianx

import android.accessibilityservice.AccessibilityService
import android.view.KeyEvent
import android.view.accessibility.AccessibilityEvent
import android.widget.Toast

class GuardianAccessibilityService : AccessibilityService() {

    private var pressCount = 0
    private var lastPressTime = 0L

    override fun onAccessibilityEvent(event: AccessibilityEvent?) {
        // Not used
    }

    override fun onInterrupt() {
        // Not used
    }

    override fun onServiceConnected() {
        super.onServiceConnected()

        Toast.makeText(
            this,
            "GuardianX Accessibility Service Enabled",
            Toast.LENGTH_SHORT
        ).show()
    }

    override fun onKeyEvent(event: KeyEvent): Boolean {

        if (event.action == KeyEvent.ACTION_DOWN &&
            event.keyCode == KeyEvent.KEYCODE_VOLUME_UP) {

            val currentTime = System.currentTimeMillis()

            if (currentTime - lastPressTime < 3000) {
                pressCount++
            } else {
                pressCount = 1
            }

            lastPressTime = currentTime

            Toast.makeText(
                this,
                "Volume Press : $pressCount",
                Toast.LENGTH_SHORT
            ).show()

            if (pressCount >= 3) {

                pressCount = 0

                Toast.makeText(
                    this,
                    "SOS Triggered",
                    Toast.LENGTH_LONG
                ).show()

                // Later we will send this to Flutter
            }

            return true
        }

        return super.onKeyEvent(event)
    }
}