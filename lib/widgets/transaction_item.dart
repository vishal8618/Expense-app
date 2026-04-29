import 'dart:math';
import 'package:flutter/material.dart';
import '../model/transaction.dart';
import 'package:intl/intl.dart';


class Transactionitem extends StatefulWidget {
  const Transactionitem({
    Key key,
    @required this.transaction,
    @required this.deleteTx,
  }) : super(key: key);

  final Transaction transaction;
  final Function deleteTx;

  @override
  _TransactionitemState createState() => _TransactionitemState();
}

class _TransactionitemState extends State<Transactionitem> {
  Color _bgcolor;
  @override
  void initState()
  {
    const availColors=[
      Colors.red,
      Colors.purple,
      Colors.yellow,
      Colors.green
    ];
    _bgcolor=availColors[Random().nextInt(4)];
   super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Card(
        elevation: 6,
       
        margin: EdgeInsets.symmetric(horizontal: 5, vertical: 7),
        child: ListTile(
          leading: CircleAvatar(
             backgroundColor: _bgcolor,
            radius: 30,
            child: Padding(
              padding: EdgeInsets.all(6),
              child: FittedBox(
                  child: Text('\$${widget.transaction.amount}')),
            ),
          ),
          title: Text(widget.transaction.title,
              style: Theme.of(context).textTheme.title),
          subtitle: Text(
            DateFormat.yMMMd().format(widget.transaction.date),
          ),
          trailing:
          MediaQuery.of(context).size.width>400?
          FlatButton.icon(
             icon: Icon(Icons.delete),
             label: Text('Delete'),
            textColor: Theme.of(context).errorColor,
            onPressed: ()=>widget.deleteTx(widget.transaction.id),
          ) 
          :IconButton(
            icon: Icon(Icons.delete),
            color: Theme.of(context).errorColor,
            onPressed: ()=>widget.deleteTx(widget.transaction.id),
          ),
        ));
  }
}
