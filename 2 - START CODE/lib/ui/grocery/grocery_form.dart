import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:grocery_project/models/grocery.dart';

class GroceryForm extends StatefulWidget {
  const GroceryForm({super.key});

  @override
  State<GroceryForm> createState() => _GroceryFormState();
}

class _GroceryFormState extends State<GroceryForm> {
  String itenName = "";

  bool get showMessage => itenName.isNotEmpty;
  bool get isValueValid => itenName.length >= 5 && itenName.contains("ronan");

  String get messageText =>
 isValueValid ? "Valid" : "5 chars min and should contain ronan";

  Color get messageColor => isValueValid ? Colors.green : Colors.red;

  // TODO Task 2.1 : add the quantity state + its validation (between 5 and 10)
    String itemQuantity = '';
    bool get isQuantityValid {
    final int? quantity = int.tryParse(itemQuantity);
  return quantity != null && quantity >= 5 && quantity <= 10;
}


// final int? quantity = int.tryParse(itemQuantity);
//   return quantity != null && quantity >= 5 && quantity <= 10;
// }
  // TODO Task 2.2 : add the selected category state
  GroceryCategory itemCategory = GroceryCategory.fruit;
  // TODO Task 2.3 : add a getter isFormValid
  bool get isFormValid => isValueValid && isQuantityValid;
  void onCreate() {
    // TODO Task 2.4 :
    //  1 - Create a grocery with the name, quantity and category
    //  2 - Send it back to the GroceryScreen and close the form

    final newGrocery = Grocery
    (
      name: itenName,
     quantity: int.parse(itemQuantity),
      category: itemCategory
      );
      //close the sheet and return to grocery screen with the new grocery
    Navigator.pop<Grocery>(context, newGrocery); 
  }
  
  void onCancel() {
    // Close the modal
    Navigator.pop(context);
  }

  void onNameChanged(String newValue) {
    setState(() {
      itenName = newValue;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text("Add a new item", style: TextStyle(fontSize: 20)),
          TextField(
            decoration: InputDecoration(label: Text("Title")),
            onChanged: onNameChanged,
          ),
          if (showMessage)
            Text(messageText, style: TextStyle(color: messageColor)),

          // TODO Task 2.1 : add the quantity TextField (digits only) + its message
          //_________________________
           TextField(
            decoration: const InputDecoration(label: Text('Quantity')),
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            onChanged: (value) {
              setState(() {
               itemQuantity = value;
              });
            },
              ),

            if (itemQuantity.isNotEmpty)
               Text(
              isQuantityValid ? 'Valid' : 'Quantity must be between 5 and 10',
              style: TextStyle(
             color: isQuantityValid ? Colors.green : Colors.red,
           ),
          ),
          //_________________________

              const SizedBox(height: 20),

          // TODO Task 2.2 : add the category DropdownButton
    //________________________
      DropdownButton<GroceryCategory>( value: itemCategory, 
        items: [ 
           for (final category in GroceryCategory.values) 
         DropdownMenuItem(   
            value: category,
            child: Row(
              children: [
                Container(color: category.color , width: 16, height: 16),
                Text(category.label),
              ],
            ),  
            ),
            ],  
       onChanged: (Category) {    
         if (Category == null) 
         return;     setState(() { 
       itemCategory = Category; 
      }); 
      }, ) ,
      //__________________________

      

          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              ElevatedButton(onPressed: onCancel, child: Text("Cancel")),
              SizedBox(width: 10),
              // TODO Task 2.3 : disable this button when the form is invalid
              ElevatedButton(onPressed: isFormValid ? onCreate: null , child: Text("Create")),
            ],
          ),
        ],
      ),
    );
  }
}
