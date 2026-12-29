// Copyright 2026 Skip
package skip.swift.uisamples

import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.size
import androidx.compose.runtime.CompositionLocalProvider
import androidx.compose.ui.Modifier
import androidx.compose.ui.layout.layout
import androidx.compose.ui.layout.onSizeChanged
import androidx.compose.ui.platform.LocalDensity
import androidx.compose.ui.platform.testTag
import androidx.compose.ui.test.assertIsDisplayed
import androidx.compose.ui.test.hasScrollToIndexAction
import androidx.compose.ui.test.getUnclippedBoundsInRoot
import androidx.compose.ui.test.junit4.ComposeContentTestRule
import androidx.compose.ui.test.onNodeWithTag
import androidx.compose.ui.test.performScrollToIndex
import androidx.compose.ui.unit.Density
import androidx.compose.ui.unit.dp
import org.junit.Assert.assertEquals
import org.junit.Assert.assertTrue
import skip.swift.ui.samples.LazyScrollTestFixture
import skip.ui.ComposeContext

fun assertNativeLazyScrollInitialLayout(
    rule: ComposeContentTestRule,
    container: Int,
    padded: Boolean
) {
    val horizontal = container < 2
    val expectedHeight = if (container == 0) 200 else 40
    val evaluatedCells = mutableSetOf<Int>()
    val contentPresentDuringMeasure = mutableListOf<Boolean>()
    val heights = mutableListOf<Int>()

    rule.setContent {
        CompositionLocalProvider(LocalDensity provides Density(1f)) {
            Box(Modifier.size(240.dp, 200.dp)) {
                Column {
                    LazyScrollTestFixture(
                        container = container,
                        padded = padded,
                        onCellEvaluated = { index ->
                            evaluatedCells.add(index)
                            Unit
                        }
                    ).Compose(ComposeContext(
                        modifier = Modifier
                            .layout { measurable, constraints ->
                                val placeable = measurable.measure(constraints)
                                contentPresentDuringMeasure.add(0 in evaluatedCells)
                                layout(placeable.width, placeable.height) {
                                    placeable.placeRelative(0, 0)
                                }
                            }
                            .onSizeChanged { heights.add(it.height) }
                    ))
                    Box(Modifier.size(20.dp).testTag("below-native-scroll"))
                }
            }
        }
    }

    rule.runOnIdle {
        assertTrue(contentPresentDuringMeasure.isNotEmpty())
        assertTrue(
            "Native lazy content must be present from the first measure",
            contentPresentDuringMeasure.all { it }
        )
        if (horizontal) {
            assertEquals(listOf(expectedHeight), heights.distinct())
        }
    }
    if (horizontal) {
        assertEquals(
            expectedHeight.toFloat(),
            rule.onNodeWithTag("below-native-scroll")
                .getUnclippedBoundsInRoot().top.value,
            0f
        )
    }

    rule.onNode(hasScrollToIndexAction()).performScrollToIndex(7)
    rule.onNodeWithTag("fuse-cell-7").assertIsDisplayed()
}
