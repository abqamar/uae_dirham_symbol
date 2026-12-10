import 'package:flutter/material.dart';
import 'package:uae_dirham_symbol/uae_dirham_symbol.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: 'E-Commerce Demo', debugShowCheckedModeBanner: false, home: DirhamSymbolExample());
  }
}

class DirhamSymbolExample extends StatelessWidget {
  const DirhamSymbolExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F6F6),
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text("UAE Dirham Symbol Example", style: TextStyle(color: Colors.white)),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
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
                      const Text("UAE Dirham Symbol TextView with amount", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      const Divider(),
                      const UaeDirhamSymbolTextView(amount: 10000.99, fontSize: 20, fontWeight: FontWeight.normal, includeDecimal: false, decoration: TextDecoration.lineThrough),
                      const UaeDirhamSymbolTextView(amount: 10000.99, fontSize: 20, color: Colors.red, spacing: 1),
                      const UaeDirhamSymbolTextView(amount: 10000.99, fontSize: 30, isFormatted: true, includeDecimal: false, fontWeight: FontWeight.bold),
                      const UaeDirhamSymbolTextView(amount: 10000.99, fontSize: 30, fontWeight: FontWeight.bold, color: Colors.green),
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
                      const Text("Symbol and amount separate styling", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      const Divider(),
                      const CustomDirhamSymbolTextView(amount: 11111.9, spacing: 1),
                      const CustomDirhamSymbolTextView(amount: 11111.99, symbolFontSize: 18, symbolFontWeight: FontWeight.bold, symbolColor: Colors.green, amountStyle: TextStyle(fontSize: 20)),
                      const CustomDirhamSymbolTextView(
                        amount: 11111.9,
                        symbolFontSize: 30,
                        includeDecimal: true,
                        isFormatted: false,
                        amountStyle: TextStyle(fontSize: 20, color: Colors.red, fontWeight: FontWeight.bold, fontFamily: 'Roboto'),
                      ),
                      const CustomDirhamSymbolTextView(
                        amount: 1111.99,
                        includeDecimal: false,
                        isFormatted: true,
                        symbolFontSize: 10,
                        symbolFontWeight: FontWeight.bold,
                        amountStyle: TextStyle(fontSize: 20, decoration: TextDecoration.lineThrough, decorationStyle: TextDecorationStyle.dashed),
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
                      const Text("Symbol with different sizes and color", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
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

              Card(
                elevation: 8,
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    children: [
                      const Text("toDirham() extension", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      const Divider(),
                      99.99.toDirham(),
                      1500.toDirham(includeDecimal: false),
                      99.99.toDirham(
                        style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.green),
                      ),
                    ],
                  ),
                ),
              ),

              Card(
                elevation: 8,
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 12,
                    children: [
                      const Center(
                        child: Text("E-commerce: deals and tags", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      ),
                      const Divider(height: 1),
                      200.toDirhamDeal(150),
                      const DirhamDealPrice(originalAmount: 500, dealAmount: 350, tagType: DirhamTagType.amountOff, includeDecimal: false),
                      const DirhamDealPrice(originalAmount: 500, dealAmount: 350, axis: Axis.vertical),
                      const Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          DirhamTag(amount: 9.99, suffix: 'Off'),
                          DirhamTag(amount: 100, prefix: 'Free delivery over', includeDecimal: false, backgroundColor: Color(0xFFE8F5E9), textColor: Color(0xFF1B5E20)),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
