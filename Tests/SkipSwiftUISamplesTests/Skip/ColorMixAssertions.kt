// Copyright 2026 Skip
package skip.swift.uisamples

import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.toPixelMap
import androidx.compose.ui.test.*
import androidx.compose.ui.test.junit4.ComposeContentTestRule
import org.junit.Assert.*

private fun centerColor(rule: ComposeContentTestRule, tag: String): Color {
    val pixels = rule.onNodeWithTag(tag).captureToImage().toPixelMap()
    return pixels[pixels.width / 2, pixels.height / 2]
}

/** Checks the drawn colors of the mixes in `ColorMixTestFixture`. */
fun assertColorMixes(rule: ComposeContentTestRule) {
    rule.waitForIdle()
    // Halfway between black and white is 0.5 in sRGB, and lightness 0.5 in Oklab, which encodes to 0.389.
    val device = centerColor(rule, "mix-device")
    assertEquals("device mix", 0.5f, device.red, 0.02f)
    val perceptual = centerColor(rule, "mix-perceptual")
    assertEquals("perceptual mix", 0.389f, perceptual.red, 0.02f)
    // A scheme color mixed fully into another draws as that color in the current scheme.
    val scheme = centerColor(rule, "mix-scheme")
    val expected = centerColor(rule, "mix-scheme-expected")
    assertEquals("scheme mix red", expected.red, scheme.red, 0.02f)
    assertEquals("scheme mix green", expected.green, scheme.green, 0.02f)
    assertEquals("scheme mix blue", expected.blue, scheme.blue, 0.02f)
}
