 import 'package:flutter/material.dart';
import 'package:spend_wise/core/app_colors.dart';
import 'package:spend_wise/models/transaction_model.dart';
import 'package:spend_wise/views/add_transaction_view.dart';
import 'package:spend_wise/views/history_view.dart';
import 'package:spend_wise/views/home_view.dart';

class RootView extends StatefulWidget {
   const RootView({super.key});

   @override
   State<RootView> createState() => _RootViewState();
 }

 class _RootViewState extends State<RootView> {

  int selectedIndex = 0;

  List<TransactionModel> transactions = [];

   @override
   Widget build(BuildContext context) {
     return Scaffold(
       body: SafeArea(
         child: IndexedStack(
          index: selectedIndex,
           children: [
             HomeView(transactions: transactions),
             HistoryView(transactions: transactions)
           ],
         ),
       ),
       floatingActionButton: FloatingActionButton(
           backgroundColor: AppColors.green,
           foregroundColor: Colors.white,
           elevation: 0,
           child: Icon(Icons.add, size: 30,),
           onPressed: ()async{
             final result = await Navigator.push<TransactionModel>(
                 context,  MaterialPageRoute(
                 builder: (context)=> AddTransactionView()));

              if(result != null && mounted){
                setState(() {
                  transactions.insert(0, result);
                });
              }
           }

       ),
       bottomNavigationBar: BottomNavigationBar(
           backgroundColor: Colors.white,
           selectedItemColor: AppColors.green,
           unselectedItemColor: AppColors.secondaryText,
           elevation: 0,
           currentIndex: selectedIndex,
           onTap: (index){
             setState(() {
               selectedIndex = index;
             });
           },
           items: [
             BottomNavigationBarItem(icon: Icon(Icons.home_outlined),activeIcon: Icon(Icons.home),
               label: "Home"
             ),
             BottomNavigationBarItem(icon: Icon(Icons.history),label: "History")
           ]),
     );
   }
 }
