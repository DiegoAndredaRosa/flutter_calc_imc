import 'package:flutter/material.dart';

class CaixaPadrao extends StatelessWidget{
  const CaixaPadrao( { super.key, required this.novaCaixaPadrao, required this.cor});
  
  final Widget novaCaixaPadrao;
  final Color cor;

  @override
  Widget build(BuildContext context){
    return Container(
      decoration: BoxDecoration(
        color: cor,
        borderRadius: BorderRadius.circular(20),
      ),
      margin: EdgeInsets.all(20),
      child: novaCaixaPadrao,
    );
  
  }
}