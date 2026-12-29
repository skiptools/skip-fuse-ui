// Copyright 2026 Skip
package skip.swift.uisamples

import androidx.compose.ui.semantics.SemanticsActions
import androidx.compose.ui.test.*
import androidx.compose.ui.test.junit4.ComposeContentTestRule
import androidx.compose.ui.text.TextLayoutResult
import androidx.compose.ui.text.TextStyle
import androidx.compose.ui.text.font.FontWeight
import org.junit.Assert.*

/** Checks the style each text is laid out with: tabular digits come from the OpenType `tnum` feature. */
fun assertMonospacedDigits(rule: ComposeContentTestRule) {
    for (tag in listOf("digits-text", "digits-font", "digits-inherited", "digits-bold-title")) {
        assertEquals(tag, "tnum", layoutStyle(rule, tag).fontFeatureSettings)
    }
    val boldTitle = layoutStyle(rule, "digits-bold-title")
    assertEquals(FontWeight.Bold, boldTitle.fontWeight)
    assertTrue("title size lost: ${boldTitle.fontSize}", boldTitle.fontSize.value > 20f)
    assertNull(layoutStyle(rule, "digits-plain").fontFeatureSettings)
}

private fun layoutStyle(rule: ComposeContentTestRule, tag: String): TextStyle {
    val results = mutableListOf<TextLayoutResult>()
    val textNode = (hasTestTag(tag) or hasAnyAncestor(hasTestTag(tag))) and
        SemanticsMatcher.keyIsDefined(SemanticsActions.GetTextLayoutResult)
    rule.onNode(textNode, useUnmergedTree = true).performSemanticsAction(SemanticsActions.GetTextLayoutResult) {
        it(results)
    }
    return results.single().layoutInput.style
}
