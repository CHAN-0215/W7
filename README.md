# **Week 7**
## Car Loan Calculator
### Learn
1. RM #,##0.00 <br>
2. Dialog <br>
3. double.parse // _loanAmount = double.parse(loanAmountCtrl.text);<br>
4. ${}<br>
5. body:Form<br>
6. DropdownButtonFormField<br>
7. items: _years.map(),<br>
8. DropdownButtonFormField(<br>
   initialValue: _loadPeriod,<br>
   items: _years.map((int item){<br>
   return DropdownMenuItem(<br>
   value: item,<br>
   child: Text('$item year(s)'));<br>
   }).toList(),<br>
9. onChanged: (int? item){<br>
   setState(() {<br>
   _loadPeriod = item!;<br>
   });<br>
10. TextFormField(<br>
    decoration: InputDecoration(<br>
    labelText: 'Interest Rate (%)'<br>
    ),<br>
    keyboardType: TextInputType.numberWithOptions(<br>
    signed: false,<br>
    decimal: true<br>
    ),<br>
    inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9.]'))],<br>
    controller: _interestRateCtrl,<br>
    //focusNode: _myFocusNode,<br>
    validator: (value){<br>
    if(value == null || value.isEmpty){<br>
    return 'Please enter interest rate';<br>
    }else{<br>
    return null;<br>
    }<br>
    },<br>
    ),<br>
11. RadioGroup(<br>
    groupValue: _carType,<br>
    onChanged: (value){<br>
    _carType = value!;<br>
    },<br>
    child: Column(<br>
    children: [<br>
    RadioListTile(value: 1,title: Text('New Car')),<br>
    RadioListTile(value: 2,title: Text('Used Car')),<br>
    ],<br>
    ),<br>
    ),<br>
12. child:Column(<br>
        child[],<br>
        ),
### Terminal :
1. flutter pub add intl:any

### Problem
1. Code can run as normal, but still have 2 bug, and 1 major error
