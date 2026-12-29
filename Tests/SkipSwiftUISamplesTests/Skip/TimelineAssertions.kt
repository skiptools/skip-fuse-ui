// Copyright 2026 Skip
package skip.swift.uisamples

import androidx.compose.ui.semantics.SemanticsProperties
import androidx.compose.ui.test.*
import androidx.compose.ui.test.junit4.ComposeContentTestRule
import org.junit.Assert.*

private fun drawnText(rule: ComposeContentTestRule, tag: String): String =
    rule.onNodeWithTag(tag).fetchSemanticsNode().config[SemanticsProperties.Text].joinToString { it.text }

/** Checks that a periodic timeline redraws with new dates while a paused one keeps its first. */
fun assertTimelineRedraws(rule: ComposeContentTestRule) {
    rule.waitForIdle()
    val first = drawnText(rule, "timeline-periodic")
    val paused = drawnText(rule, "timeline-paused")
    rule.waitUntil(timeoutMillis = 5000) { drawnText(rule, "timeline-periodic") != first }
    val second = drawnText(rule, "timeline-periodic")
    rule.waitUntil(timeoutMillis = 5000) { drawnText(rule, "timeline-periodic") != second }
    assertTrue("the periodic timeline's dates move forward", second.toDouble() > first.toDouble())
    assertEquals("a paused timeline keeps its first date", paused, drawnText(rule, "timeline-paused"))
}
