// Copyright 2026 Skip
package skip.swift.uisamples

import androidx.compose.ui.graphics.toPixelMap
import androidx.compose.ui.test.*
import androidx.compose.ui.test.junit4.ComposeContentTestRule
import org.junit.Assert.*

/** The red channel at the center of a tagged node, as drawn. */
private fun centerRed(rule: ComposeContentTestRule, tag: String): Float {
    val pixels = rule.onNodeWithTag(tag).captureToImage().toPixelMap()
    return pixels[pixels.width / 2, pixels.height / 2].red
}

/** Checks the opacity each hierarchical style draws at, measured against the opaque primary over white. */
fun assertHierarchicalStyleOpacities(rule: ComposeContentTestRule) {
    rule.waitForIdle()
    val primary = centerRed(rule, "style-primary")
    fun opacity(tag: String): Float = (1f - centerRed(rule, tag)) / (1f - primary)
    val secondary = opacity("style-secondary")
    val tertiary = opacity("style-tertiary")
    val quaternary = opacity("style-quaternary")
    assertEquals("tertiary", 0.3f, tertiary, 0.03f)
    assertEquals("quaternary", 0.18f, quaternary, 0.03f)
    assertTrue("secondary $secondary is fainter than primary", secondary < 0.99f)
    assertTrue("tertiary $tertiary is fainter than secondary $secondary", tertiary < secondary)
}
