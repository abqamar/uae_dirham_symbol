## 0.0.7

* Added `DirhamCounter`, an animated count-up/down amount with the Dirham symbol. Works with whole and decimal amounts and animates from the value currently shown when `amount` changes.
* Counter timing controls: `duration`, `increaseDuration` / `decreaseDuration` (different length when the amount goes up or down), `speed` multiplier, `delay`, and `curve`. Also `animateOnFirstBuild`, `onEnd`, plus `style`, `includeDecimal`, `isFormatted` and `spacing`.
* Added `DirhamCounterController.replay()` to re-run the count from 0.
* Added the `num.toDirhamCounter()` shortcut.
* Symbol now renders at 0.9x the amount's font size by default, because the Dirham glyph is taller than digits (about 0.85 em vs 0.71 em) and looked oversized. Applies to `UaeDirhamSymbolTextView`, `toDirham()`, `DirhamDealPrice`, `DirhamTag` and `DirhamCounter`. New `symbolScale` parameter on each (use `1.0` for the previous look). `UaeDirhamSymbol` and `CustomDirhamSymbolTextView` are unchanged.
* Example app: added an animated counter demo.

## 0.0.6

* Added `num.toDirham()` extension, e.g. `99.99.toDirham(style: ...)`.
* Added e-commerce widgets: `DirhamDealPrice` (struck-through original price, deal price, `-25%` or `Save AED x` tag) with the `200.toDirhamDeal(150)` shortcut, and `DirhamTag` pill badge (e.g. `9.99 Off`, `Free delivery over AED 100`).
* Example app: added demos for `toDirham()`, `toDirhamDeal()`, `DirhamDealPrice` and `DirhamTag`.
* Example app: upgraded the Android build to AGP 9.5.3, Gradle 9.9.4 and built-in Kotlin (Kotlin plugin pinned to 2.2.21). `android.newDsl=false` is kept for now because Flutter's Gradle plugin still needs AGP's old DSL.

## 0.0.5

* Added CustomDirhamSymbolTextView to apply customization for both symbol and amount separately.
* Added spacing between symbol and amount. Its up to you to add space or not. Default is 0
* More control on amount display by passing includeDecimal true/false and isFomatted true/false
