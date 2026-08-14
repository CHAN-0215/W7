// Controller
final TextEditingController ageController = TextEditingController();

void _TaxCalculation() {
  int age = int.tryParse(ageController.text) ?? 0 ;
}

TextField(
    controller: ageController,
        decoration: InputDecoration(
            border : OutlineInputBorder(),
                labelText : 'Age',
                hintText: 'Enter your age'
            ),
)

// DropdownButton

final List<String> item = ['Malaysia','Non Malaysia'];

String? selectedItem = 'Malaysia';

DropdownButton<String>(
                  value: selectedItem,

                  items: item.map((String item){
                    return DropdownMenuItem<String>(
                      value: item,
                      child: Text(item),
                    );
                  }).toList(),

                  onChanged:  (String? newValue) {
                      setState(() {
                      selectedItem = newValue;
                      });
                      },
              ),

// TextField

TextField(
                controller: taxIncomeController,
                decoration: InputDecoration(
                  border : OutlineInputBorder(),
                  labelText : 'Taxable Income',
                  hintText: 'Enter your taxable income'
                ),
              ),const SizedBox(height: 20),

// Output 2 decimal places

Text('Total Income after tax : Rm ${_taxIncome.toStringAsFixed(2)}')
