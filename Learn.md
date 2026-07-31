# Learn - Car Loan Calculator

## 📚 Key Concepts

### 1. Currency Formatting
- **`RM #,##0.00`** - Format numbers as Malaysian Ringgit currency
- Example: `1234.5` → `RM 1,234.50`

### 2. Dialog
- Pop-up windows to show messages or get user input
- Used for alerts, confirmations, or displaying results

### 3. Parsing Strings to Numbers
- **`double.parse()`** - Convert text input to decimal numbers
- Example: `_loanAmount = double.parse(loanAmountCtrl.text);`

### 4. String Interpolation
- **`${}`** - Insert variables directly into strings
- Example: `'Total: $total'` or `'Price: ${price} RM'`

### 5. Form Body
- **`body: Form`** - Create a form widget to group input fields
- Enables validation and organized input collection

### 6. Dropdown Selection
- **`DropdownButtonFormField`** - Create a dropdown menu for selection
- Perfect for choosing from predefined options

### 7. Mapping List to Dropdown Items
- **`items: _years.map()`** - Convert a list into dropdown menu items
- Transforms data into UI elements

### 8. Complete Dropdown Example
```dart
DropdownButtonFormField(
  initialValue: _loadPeriod,
  items: _years.map((int item) {
    return DropdownMenuItem(
      value: item,
      child: Text('$item year(s)')
    );
  }).toList(),
  onChanged: (int? item) {
    setState(() {
      _loadPeriod = item!;
    });
  },
)
```

### 9. State Management with onChanged
- **`onChanged`** - Triggered when user selects a new value
- **`setState()`** - Updates the UI when data changes

### 10. Text Input Field with Validation
```dart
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
  validator: (value) {
    if (value == null || value.isEmpty) {
      return 'Please enter interest rate';
    } else {
      return null;
    }
  },
)
```
- **Key features:**
  - Label text for description
  - Number-only keyboard with decimal support
  - Input filtering (only numbers and dots allowed)
  - Validation to ensure input is provided

### 11. Radio Button Group
```dart
RadioGroup(
  groupValue: _carType,
  onChanged: (value) {
    _carType = value!;
  },
  child: Column(
    children: [
      RadioListTile(value: 1, title: Text('New Car')),
      RadioListTile(value: 2, title: Text('Used Car')),
    ],
  ),
)
```
- Allows single selection from multiple options
- Great for binary or mutually exclusive choices

### 12. Column Layout
```dart
Column(
  children: [
    // widget 1,
    // widget 2,
    // ...
  ],
)
```
- Arranges widgets vertically
- Fundamental layout widget in Flutter

## 🛠 Installation Command

```bash
flutter pub add intl:any
```
- Adds the `intl` package for internationalization and number formatting

## ⚠️ Notes

- The code runs normally but contains 2 bugs and 1 major error that need fixing
- **Update**: Successfully pushed to remote repository on $(date)
