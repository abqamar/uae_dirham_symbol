## 0.0.6

* Added `num.toDirham()` extension, e.g. `99.99.toDirham(style: ...)`.
* Added e-commerce widgets: `DirhamDealPrice` (struck-through original price, deal price, `-25%` or `Save AED x` tag) with the `200.toDirhamDeal(150)` shortcut, and `DirhamTag` pill badge (e.g. `9.99 Off`, `Free delivery over AED 100`).
* Example app: added demos for `toDirham()`, `toDirhamDeal()`, `DirhamDealPrice` and `DirhamTag`.
* Example app: upgraded the Android build to AGP 9.5.3, Gradle 9.9.4 and built-in Kotlin (Kotlin plugin pinned to 2.2.21). `android.newDsl=false` is kept for now because Flutter's Gradle plugin still needs AGP's old DSL.

## 0.0.5

* Added CustomDirhamSymbolTextView to apply customization for both symbol and amount separately.
* Added spacing between symbol and amount. Its up to you to add space or not. Default is 0
* More control on amount display by passing includeDecimal true/false and isFomatted true/false
