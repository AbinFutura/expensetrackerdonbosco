import 'package:flutter/material.dart';
import 'package:spend_wise/core/app_colors.dart';
import 'package:spend_wise/models/transaction_model.dart';

class AddTransactionView extends StatefulWidget {
  const AddTransactionView({super.key});

  @override
  State<AddTransactionView> createState() => _AddTransactionViewState();
}

class _AddTransactionViewState extends State<AddTransactionView> {

  bool isIncome = false;
  String? selectedCategory;
  DateTime selectedDate = DateTime.now();
 //categories for transaction
  List<String> categories = ['Food','Shopping','Travel','Salary','Education','Bills','Others'];
  
  Future<void> selectDate() async{
    final date = await showDatePicker(
        context: context,
        initialDate: selectedDate,
        firstDate: DateTime(2000), 
        lastDate: DateTime.now()
    );
    
    if(date != null && mounted){
      setState(() {
        selectedDate = date;
      });
    }
  }
  
  final formKey = GlobalKey<FormState>();

  final titleController = TextEditingController();
  final amountController = TextEditingController();

  void saveTransaction(){
    if(!formKey.currentState!.validate()){
      return;
    }
    final transaction = TransactionModel(
        title: titleController.text.trim(),
        amount: double.parse(amountController.text),
        category: selectedCategory!,
        isIncome: isIncome,
        date: selectedDate
    );
    Navigator.pop(context, transaction);
  }

  @override
  void dispose() {
    titleController.dispose();
    amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Add Transaction', style: TextStyle(fontWeight: FontWeight.bold),),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Title', style: TextStyle(fontWeight: FontWeight.w600),),
              const SizedBox(height: 8,),
              TextFormField(
                controller: titleController,
                validator: (value){
                  if(value == null || value.trim().isEmpty){
                    return "Enter a title";
                  }
                  return null;
                },
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20)
                  ),
                  hintText: 'e.g Groceries',
                  prefixIcon: Icon(Icons.label_outline)
                ),
              ),
              SizedBox(height: 20,),
              Text("Amount", style: TextStyle(fontWeight: FontWeight.w600),),
              SizedBox(height: 8,),
              TextFormField(
                controller: amountController,
                validator: (value){
                  if(value == null || value.isEmpty){
                    return "Enter amount";
                  }
                  return null;
                },
                keyboardType: TextInputType.numberWithOptions(decimal: true),
                decoration: InputDecoration(
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20)
                    ),
                    hintText: 'Enter amount',
                    prefixIcon: Icon(Icons.wallet)
                ),
              ),
              SizedBox(height: 20,),
              Text('Transaction Type', style: TextStyle(fontWeight: FontWeight.w600),),
              SizedBox(height: 8,),
              Row(
                children: [
                  Expanded(
                      child:ChoiceChip(
                          label: Text('Income'),
                          selected: isIncome,
                         onSelected: (value){
                            setState(() {
                              isIncome = true;
                            });
                         },
                      ) ),
                  Expanded(child: ChoiceChip(label: Text("Expense"),
                      selected: !isIncome,
                    onSelected: (value){
                    setState(() {
                      isIncome = false;
                    });
                    },
                  ))
                ],
              ),
              SizedBox(height: 20,),
              Text('Category', style: TextStyle(fontWeight: FontWeight.w600),),
              SizedBox(height: 8,),
              DropdownButtonFormField<String>(
                  decoration: InputDecoration(
                    hintText: "Select Category",
                    prefixIcon: Icon(Icons.category_outlined)
                  ),
                  items: categories.map((item){
                    return DropdownMenuItem( value: item,child: Text(item),);
                  }).toList(),
                  onChanged: (value){
                    setState(() {
                      selectedCategory = value;
                    });
                  },
              validator: (value){
                    if(value == null){
                      return "Select a category";
                    }
                    return null;
              },
              ),
              SizedBox(height: 20,),
              Text("Date", style: TextStyle(fontWeight: FontWeight.w600),),
              SizedBox(height: 8,),
              InkWell(
                onTap: selectDate,
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColors.border),
                   borderRadius: BorderRadius.circular(12)

                  ),
                  child: Row(
                    children: [
                      Icon(Icons.calendar_today_outlined),
                      SizedBox(width: 12,),
                      Text("${selectedDate.day}/${selectedDate.month}/${selectedDate.year}"),
                      Spacer(),
                      Icon(Icons.keyboard_arrow_down)
                    ],
                  ),
                ),
              ),
              SizedBox(height: 30,),

              SizedBox(
                height: 54,
                width: double.infinity,
                child: ElevatedButton(
                    onPressed: saveTransaction,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.green,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)
                      )
                    ),
                    child: Text('Save Transaction', style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600
                    ),)),
              )



            ],
          ),
        ),
      ),

    );
  }
}
