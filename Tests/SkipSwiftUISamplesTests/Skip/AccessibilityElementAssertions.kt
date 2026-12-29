// Copyright 2026 Skip
package skip.swift.uisamples

import androidx.compose.ui.semantics.SemanticsProperties
import androidx.compose.ui.semantics.getOrNull
import androidx.compose.ui.test.*
import androidx.compose.ui.test.junit4.ComposeContentTestRule
import org.junit.Assert.*

/** Reads the merged semantics tree, as TalkBack does: cleared children are left out of it. */
fun assertAccessibilityElements(rule: ComposeContentTestRule) {
    rule.waitForIdle()
    val combined = rule.onNodeWithTag("element-combine").fetchSemanticsNode()
    assertEquals(listOf("Combined", "400 mg"), combined.config.getOrNull(SemanticsProperties.Text)?.map { it.text })
    rule.onNode(hasText("Log Combined") and hasClickAction()).assertExists()

    val ignored = rule.onNodeWithTag("element-ignore").fetchSemanticsNode()
    assertEquals(listOf("Ignored, 400 milligrams"), ignored.config.getOrNull(SemanticsProperties.ContentDescription))
    assertNull(ignored.config.getOrNull(SemanticsProperties.Text))
    assertTrue(ignored.children.isEmpty())
    rule.onAllNodesWithText("Log Ignored").assertCountEquals(0)

    val defaulted = rule.onNodeWithTag("element-default").fetchSemanticsNode()
    assertNull(defaulted.config.getOrNull(SemanticsProperties.Text))
    assertTrue(defaulted.children.isEmpty())
    rule.onAllNodesWithText("Default").assertCountEquals(0)

    val contained = rule.onNodeWithTag("element-contain").fetchSemanticsNode()
    assertEquals(true, contained.config.getOrNull(SemanticsProperties.IsTraversalGroup))
    assertNull(contained.config.getOrNull(SemanticsProperties.Text))
    rule.onNode(hasText("Contained") and hasAnyAncestor(hasTestTag("element-contain"))).assertExists()
    rule.onNode(hasText("Log Contained") and hasClickAction()).assertExists()
}
