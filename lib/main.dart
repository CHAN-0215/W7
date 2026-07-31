import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart' as intl;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Loan Tester',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Loan Tester'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  double _loanAmount = 0.0;
  double _netIncome = 0.0;
  double _interestRate = 0.0;
  int _loanPeriod = 1;
  bool _hasGuarantor = false;
  int _carType = 1; //1 = New, 2 = Used
  double _repaymentAmount = 0.0;
  String _repaymentOutput = "";
  final _years = [1,2,3,4,5,6,7,8,9];

  //Controller
  final _loanAmountCtrl = TextEditingController();
  final _netIncomeCtrl = TextEditingController();
  final _interestRateCtrl = TextEditingController();

  //FocusNode
  final _myFocusNode = FocusNode();
  
  //Currency Formatter
  final myCurrency = intl.NumberFormat("#,##0.00","ms_MY"); //ISO language + country code

  //Form State - manages the overall form status
  final _formKey = GlobalKey<FormState>();

  void myAlertDialog(){
    AlertDialog eligiblityAlertDialog = AlertDialog(
      title: Text("Eligibility"),
      content: Text('You are not eligible for this loan'
        'Get a guarantor to proceed.'),
      actions: [
        TextButton(
            onPressed: (){
              Navigator.pop(context);
            },
            child: Text('OK'))
      ],
    );
    showDialog(
        context: context,
        builder: (BuildContext context){
          return eligiblityAlertDialog;
        });
  }

  void calculateRepayment(){
    _loanAmount = double.parse(_loanAmountCtrl.text);
    _netIncome = double.parse(_netIncomeCtrl.text);
    _interestRate = double.parse(_interestRateCtrl.text);
    var interest = _loanAmount * _loanPeriod * (_interestRate/100);
    _repaymentAmount = (_loanAmount + interest) / (_loanPeriod * 12);
    bool eligible = _netIncome * 0.3 >= _repaymentAmount;
    if(eligible || _hasGuarantor){
      _repaymentOutput = 'Repayment Amount : '
          '${myCurrency.currencySymbol}'
          '${myCurrency.format(_repaymentAmount)}'
          '\n'
          'Eligibility : ${eligible ? 'Eligible' : 'Not eligible'}';
    }else{
      myAlertDialog();
    }
  }



  @override
  void dispose() {
    super.dispose();
    _loanAmountCtrl.dispose();
    _netIncomeCtrl.dispose();
    _interestRateCtrl.dispose();
  }

  void calculateMonthlyPayment(){
    _loanAmount = double.tryParse(_loanAmountCtrl.text)!;
    _netIncome = double.tryParse(_netIncomeCtrl.text)!;
    _interestRate = double.tryParse(_interestRateCtrl.text)!;
    var interest = _loanAmount * (_interestRate/100) * _loanPeriod;
    _repaymentAmount = (_loanAmount + interest) / (_loanPeriod * 12);
    if(_repaymentAmount < _netIncome * 0.3){
      //Eligible for the car loan
      _repaymentOutput = "Monthly Payment : ${myCurrency.currencySymbol} "
          "${_repaymentAmount.toStringAsFixed(2)} \n"
          "Eligible";
    }else{
      _repaymentOutput = "Not Eligible";
      AlertDialog notEligibleAlert = AlertDialog(
        title: Text('Loan Eligibility'),
        content: Text('You are not eligible for this loan.'),
        icon: Icon(Icons.money_off),
        iconColor: Colors.red[700],
        actions: [
          TextButton(
            onPressed: (){
              Navigator.pop(context);
            },
            child: Text('OK'),
          ),
        ],
      );
      showDialog(
        context: context,
        builder: (context)=> notEligibleAlert,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Form(
        key: _formKey,
        child: Center(
          child: Column(
            mainAxisAlignment:
            MainAxisAlignment.center,
            children: [
              //Insert UI widgets here
              TextFormField(
                decoration: InputDecoration(
                    labelText: 'Loan Amount (RM)'
                ),
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                //controller: laonAmountCtrl,
                //focusNode: _myFocusNode,
                validator: (value){
                  if(value == null || value.isEmpty){
                    return 'Please enter loan amount';
                  }else{
                    return null;
                  }
                },
              ),
              TextFormField(
                decoration: InputDecoration(
                    labelText: 'Net Income (RM)'
                ),
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                controller: _netIncomeCtrl,
                //focusNode: _myFocusNode,
                validator: (value){
                  if(value == null || value.isEmpty){
                    return 'Please enter net income';
                  }else{
                    return null;
                  }
                },
              ),

              DropdownButtonFormField(
                  initialValue: _loanPeriod,
                  items: _years.map((int item){
                    return DropdownMenuItem(
                        value: item,
                        child: Text('$item year(s)'));
                  }).toList(),
                  onChanged: (int? item){
                    setState(() {
                      _loanPeriod = item!;
                    });
                  }),

              TextFormField(
                decoration: InputDecoration(
                    labelText: 'Interest Rate (%)'
                ),
                keyboardType: TextInputType.numberWithOptions(
                    signed: false,
                    decimal: true
                ),
                inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9.]'))],
                controller: _interestRateCtrl,
                //focusNode: _myFocusNode,
                validator: (value){
                  if(value == null || value.isEmpty){
                    return 'Please enter interest rate';
                  }else{
                    return null;
                  }
                },
              ),
              CheckboxListTile(
                value: _hasGuarantor,
                title: Text('I have guarantor'),
                onChanged: (value){
                  setState(() {
                    _hasGuarantor = value!;
                  });
                },
              ),
              const Align(
                alignment: .centerLeft,
                child: Text('Car Type',textDirection: .ltr),
              ),
              RadioGroup(
                groupValue: _carType,
                onChanged: (value){
                  _carType = value!;
                },
                child: Column(
                  children: [
                    RadioListTile(value: 1,title: Text('New Car')),
                    RadioListTile(value: 2,title: Text('Used Car')),
                  ],
                ),
              ),
              Expanded(child: SizedBox()),
              Text(_repaymentOutput),
              ElevatedButton(
                  onPressed: (){
                    if(_form_key.currentState!.validate()){
                      calculateRepayment();
                    }
                  },
                  child: Text('Calculate'))
            ],
          ),
        ),
      ),

    );
  }
}
