import 'package:flutter/material.dart';
//import 'dart:io';

class TelaInfos extends StatefulWidget {
  const TelaInfos({super.key, required this.title});

  final String title;

  @override
  State<TelaInfos> createState() => _TelaInfos();
}


class _TelaInfos extends State<TelaInfos> {

  @override
  Widget build(BuildContext context) {
    
    
    return Scaffold(
      appBar: AppBar(
        
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        
        title: Text(widget.title),
        
      ),
      body: Center(
        
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          
          
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                Center(child: const Text('IMC categorias',  style: TextStyle(fontWeight: FontWeight.bold,fontSize: 25),),
                ),
              ],),
              
              SizedBox(height: 30),

              Row(
                children: [
                Expanded(child: const Text('Menos que 18.5',  style: TextStyle(fontWeight: FontWeight.bold,fontSize: 30),),
                ),
              ],),

              Row(
                children: [
                Expanded(child: const Text('Você está abaixo do peso.',  style: TextStyle(fontSize: 30),),
                ),
              ],),

              SizedBox(height: 30),

              Row(
                children: [
                Expanded(child: const Text('De 18.5 a 24.9',  style: TextStyle(fontWeight: FontWeight.bold,fontSize: 30),),
                ),
              ],),

              Row(
                children: [
                Expanded(child: const Text('Você está no peso normal.',  style: TextStyle(fontSize: 30),),
                ),
              ],),

              SizedBox(height: 30),

              Row(
                children: [
                Expanded(child: const Text('De 25 a 29.9',  style: TextStyle(fontWeight: FontWeight.bold,fontSize: 30),),
                ),
              ],),

              Row(
                children: [
                Expanded(child: const Text('Você está acima do peso.',  style: TextStyle(fontSize: 30),),
                ),
              ],),
            
              SizedBox(height: 30),

              Row(
                children: [
                Expanded(child: const Text('30 ou mais',  style: TextStyle(fontWeight: FontWeight.bold,fontSize: 30),),
                ),
              ],),

              Row(
                children: [
                Expanded(child: const Text('obesidade.',  style: TextStyle(fontSize: 30),),
                ),
              ],),

            ],
          )
          
       
          

        ),
        
      ),
      
     
    );      
  }
}