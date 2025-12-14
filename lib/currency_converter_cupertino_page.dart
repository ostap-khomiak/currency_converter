import 'package:flutter/cupertino.dart';

class CurrencyConverterCupertinoPage extends StatefulWidget {
  const CurrencyConverterCupertinoPage({super.key});

  @override
  State<CurrencyConverterCupertinoPage> createState() => _CurrencyConverterCupertinoPageState();
  
}

class _CurrencyConverterCupertinoPageState extends State<CurrencyConverterCupertinoPage> {

  double result = 0;
  final TextEditingController textEditingController = TextEditingController();

  void convert() {
    result = double.parse(textEditingController.text) * 3.6; // 3.6 is the current conversion rate from USD to PLN
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: CupertinoColors.systemGrey3,
      navigationBar: const CupertinoNavigationBar(
        middle: Text('Currency Converter'),
        backgroundColor: CupertinoColors.systemGrey2,
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              'PLN ${result.toStringAsFixed(2)}',              
              style: TextStyle(
                fontSize: 48,
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255, 0, 255, 255),
              ),
            ),
            Padding(
              padding: EdgeInsetsGeometry.fromLTRB(16, 0, 16, 0),
              child: CupertinoTextField(
                controller: textEditingController,
                placeholder: 'Enter the amount in USD',
                prefix: Icon(CupertinoIcons.money_dollar),
                decoration: BoxDecoration(
                  border: Border.all(width: 2),
                  borderRadius: BorderRadius.all(Radius.circular(16)),
                  color: CupertinoColors.systemGrey2,
                ),
                style: const TextStyle(color: CupertinoColors.white),
                keyboardType: TextInputType.numberWithOptions(decimal: true),
                ),
              ),
            Padding(
              padding: EdgeInsets.all(16),
              child: CupertinoButton(
                onPressed: convert,
                color: CupertinoColors.black,
                minimumSize: Size(double.infinity, 50),
                child: const Text('Convert'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}