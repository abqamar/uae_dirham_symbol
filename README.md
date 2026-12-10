Use UAE Dirham Symbol as Text in your application. Avoid adding dirham font and manage the code. Just Use UaeDirhamSymbolTextView and pass decimal number to the parameter "amount" and you will get the amount formatted with dirham symbol.
No SVG pure Text Widget. Use CustomDirhamSymbolTextView to customize both symbol and amount text separately.

[![pub package](https://img.shields.io/pub/v/uae_dirham_symbol.svg)](https://pub.dev/packages/uae_dirham_symbol)
[![license](https://img.shields.io/badge/license-MIT-blue.svg)](https://opensource.org/licenses/MIT)

## Features

Use UAE Dirham symbol with custom styling.

## Getting started

Only add [uae_dirham_symbol](https://pub.dev/packages/uae_dirham_symbol) package to your pubspec.yaml.

```yaml
dependencies:
  uae_dirham_symbol: ^0.0.6
```

## Usage

```dart
class DirhamSymbolExample extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F6F6),
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text(
          "UAE Dirham Symbol Example",
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(vertical: 10, horizontal: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Card(
              elevation: 8,
              child: Padding(
                padding: EdgeInsets.all(10),
                child: Column(
                  children: [
                    const Text(
                      "UAE Dirham Symbol TextView with amount",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const Divider(),
                    const UaeDirhamSymbolTextView(
                      amount: 10000.99,
                      fontSize: 20,
                      fontWeight: FontWeight.normal,
                      includeDecimal: false,
                      decoration: TextDecoration.lineThrough,
                    ),
                    const UaeDirhamSymbolTextView(
                      amount: 10000.99,
                      fontSize: 20,
                      color: Colors.red,
                      spacing: 1,
                    ),
                    const UaeDirhamSymbolTextView(
                      amount: 10000.99,
                      fontSize: 30,
                      isFormatted: true,
                      includeDecimal: false,
                      fontWeight: FontWeight.bold,
                    ),
                    const UaeDirhamSymbolTextView(
                      amount: 10000.99,
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                    ),
                  ],
                ),
              ),
            ),

            Card(
              elevation: 8,
              child: Padding(
                padding: EdgeInsets.all(10),
                child: Column(
                  children: [
                    const Text(
                      "Symbol and amount separate styling",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const Divider(),
                    const CustomDirhamSymbolTextView(
                      amount: 11111.9,
                      spacing: 1,
                    ),
                    const CustomDirhamSymbolTextView(
                      amount: 11111.99,
                      symbolFontSize: 18,
                      symbolFontWeight: FontWeight.bold,
                      symbolColor: Colors.green,
                      amountStyle: TextStyle(fontSize: 20),
                    ),
                    const CustomDirhamSymbolTextView(
                      amount: 11111.9,
                      symbolFontSize: 30,
                      includeDecimal: true,
                      isFormatted: false,
                      amountStyle: TextStyle(
                        fontSize: 20,
                        color: Colors.red,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'Roboto',
                      ),
                    ),
                    const CustomDirhamSymbolTextView(
                      amount: 1111.99,
                      includeDecimal: false,
                      isFormatted: true,
                      symbolFontSize: 10,
                      symbolFontWeight: FontWeight.bold,
                      amountStyle: TextStyle(
                        fontSize: 20,
                        decoration: TextDecoration.lineThrough,
                        decorationStyle: TextDecorationStyle.dashed,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            Card(
              elevation: 8,
              child: Padding(
                padding: EdgeInsets.all(10),
                child: Column(
                  children: [
                    const Text(
                      "Symbol with different sizes and color",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const Divider(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      spacing: 20,
                      children: [
                        UaeDirhamSymbol(fontSize: 20, color: Colors.green),
                        UaeDirhamSymbol(fontSize: 30, color: Colors.red),
                        UaeDirhamSymbol(fontSize: 40, color: Colors.amber),
                        UaeDirhamSymbol(fontSize: 50, color: Colors.blue),
                        UaeDirhamSymbol(fontSize: 60),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
```

## Quick extension and e-commerce widgets

```dart
99.99.toDirham();                       // symbol + 99.99
1500.toDirham(includeDecimal: false);   // symbol + 1,500
99.99.toDirham(style: const TextStyle(fontSize: 22, color: Colors.green));

200.toDirhamDeal(150);                  // 150 (200 struck through) + "-25%" tag

const DirhamDealPrice(
  originalAmount: 500,
  dealAmount: 350,
  tagType: DirhamTagType.amountOff,     // percent | amountOff | none
  axis: Axis.vertical,
);

const DirhamTag(amount: 9.99, suffix: 'Off');                 // pill: 9.99 Off
const DirhamTag(amount: 100, prefix: 'Free delivery over');
```

## Parameters (UaeDirhamSymbol)

| Type        | Name       | Description                 |
| ----------- | ---------- | --------------------------- |
| double?     | fontSize   | Default                     |
| FontWeight? | fontWeight | FontWeight.normal (Default) |
| Color?      | color      | no color (uses theme color) |
| TextAlign?  | textAlign  | TextAlign.start (Default)   |

## Parameters (UaeDirhamSymbolTextView)

| Type                 | Name            | Description                                     |
| -------------------- | --------------- | ----------------------------------------------- |
| double               | amount          | any number (Ex: 10.0)                           |
| double?              | fontSize        | Default                                         |
| FontWeight?          | fontWeight      | FontWeight.normal (Default)                     |
| bool?                | includeDecimal  | show decimal value - default true               |
| bool?                | isFormatted     | amount formatting with comma - default true     |
| Color?               | color           | no color (uses theme color)                     |
| TextAlign?           | textAlign       | TextAlign.start (Default)                       |
| int?                 | spacing         | Default = 0 - Spacing between amount and symbol |
| TextDecoration?      | decoration      | apply decoration on amount                      |
| TextDecorationStyle? | decorationStyle | apply decoration style on amount                |

## Parameters (CustomDirhamSymbolTextView)

| Type        | Name             | Description                                     |
| ----------- | ---------------- | ----------------------------------------------- |
| double      | amount           | any number (Ex: 10.0)                           |
| Color?      | symbolColor      | no color (uses theme color)                     |
| double?     | symbolFontSize   | Symbol font size                                |
| FontWeight? | symbolFontWeight | FontWeight.normal (Default)                     |
| TextAlign?  | textAlign        | TextAlign.start (Default)                       |
| int?        | spacing          | Default = 0 - Spacing between amount and symbol |
| bool?       | includeDecimal   | default = true                                  |
| TextStyle?  | amountStyle      | Use TextStyle for amount                        |
| bool?       | includeDecimal   | show decimal value - default true               |
| bool?       | isFormatted      | amount formatting with comma - default true     |

## Parameters (toDirham)

`num.toDirham()` and `num.toDirhamDeal()` are extensions on `int` and `double`.

| Type       | Name           | Description                                     |
|------------|----------------|-------------------------------------------------|
| TextStyle? | style          | Style for symbol and amount                     |
| bool       | includeDecimal | show decimal value - default true               |
| bool       | isFormatted    | amount formatting with comma - default true     |
| int        | spacing        | Default = 0 - Spacing between amount and symbol |

`toDirhamDeal(dealAmount, {tagType})` takes the deal price and an optional `DirhamTagType` (default `percent`).

## Parameters (DirhamDealPrice)

| Type          | Name               | Description                                  |
|---------------|--------------------|----------------------------------------------|
| double        | originalAmount     | price before discount (shown struck through) |
| double        | dealAmount         | price after discount                         |
| DirhamTagType | tagType            | percent (Default) / amountOff / none         |
| Axis          | axis               | Axis.horizontal (Default) / Axis.vertical    |
| TextStyle?    | dealStyle          | style for the deal price                     |
| TextStyle?    | originalStyle      | style for the original price                 |
| Color         | tagBackgroundColor | tag background - default red                 |
| Color         | tagTextColor       | tag text color - default white               |
| bool          | includeDecimal     | show decimal value - default true            |
| double        | gap                | Default = 8 - Spacing between price and tag  |

The tag is hidden when `dealAmount` is not lower than `originalAmount`.

## Parameters (DirhamTag)

| Type                 | Name            | Description                                  |
|----------------------|-----------------|----------------------------------------------|
| double               | amount          | any number (Ex: 9.99)                        |
| String?              | prefix          | text before the amount (Ex: "Save")          |
| String?              | suffix          | text after the amount (Ex: "Off")            |
| Color                | backgroundColor | pill background - default red                |
| Color                | textColor       | pill text color - default white              |
| double               | fontSize        | Default = 12                                 |
| bool                 | includeDecimal  | show decimal value - default true            |
| bool                 | isFormatted     | amount formatting with comma - default true  |
| BorderRadiusGeometry | borderRadius    | Default = fully rounded pill                 |
| EdgeInsetsGeometry   | padding         | Default = horizontal 10, vertical 4          |

## Preview

<img src="https://raw.githubusercontent.com/abqamar/uae_dirham_symbol/refs/heads/main/screenshots/preview.png" alt="Examples" width="400"/>

## License

MIT License - see [LICENSE](LICENSE) for details.

## Support

For support or questions, please open an issue in the GitHub repository or contact the development team.
