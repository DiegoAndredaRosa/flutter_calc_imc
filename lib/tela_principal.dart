import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_calc_imc/calculadora_imc.dart';
import 'package:flutter_calc_imc/tela_infos.dart';
import 'caixa_padrao.dart';
import 'constantes.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

enum Sexo{
  masculino,feminino,
}


class _MyHomePageState extends State<MyHomePage> {
  late String peso;
  late String altura;
  Sexo? sexoSelecionado;
  bool mostrarBotao = true;

  final TextEditingController pesoController = TextEditingController();
  final TextEditingController alturaController = TextEditingController();
  String resultadoIMC = '';
  String resultadoEscrito = '';
  /*final FocusNode _focusPeso = FocusNode();
  final FocusNode _focusAltura = FocusNode();*/


  @override
  Widget build(BuildContext context) {
    
    
    return Scaffold(
      appBar: AppBar(
        
        backgroundColor: kCorDesmarcado,
      
        title: Text(widget.title,style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20),),
        
        actions: [
          IconButton(onPressed: (){
            Navigator.push(context, MaterialPageRoute(builder: (context){return TelaInfos(title: 'Tela Infos',);}));
          }, icon: Icon(Icons.info_outline)),
        ],


      ),
      body: Center(
        
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          
          
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        sexoSelecionado = Sexo.masculino;
                        
                      });
                    },
                  child: CaixaPadrao(
                    cor: sexoSelecionado == Sexo.masculino ? kCorMarcado : kCorDesmarcado,
                  novaCaixaPadrao: Column(
                    mainAxisAlignment: MainAxisAlignment.center,

                    children: [
                      Icon(Icons.male, size:80,),
                      SizedBox(height: 15,),
                      Text('Masculino', style: TextStyle(fontSize: 20),),
                    ],
                  ),
                )
                ),
                ),
                                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        sexoSelecionado = Sexo.feminino;
                        
                      });
                    },
                  child: CaixaPadrao(
                    cor: sexoSelecionado == Sexo.feminino ? kCorMarcado : kCorDesmarcado,
                  novaCaixaPadrao: Column(
                    mainAxisAlignment: MainAxisAlignment.center,

                    children: [
                      Icon(Icons.female, size:80,),
                      SizedBox(height: 15,),
                      Text('Feminino', style: TextStyle(fontSize: 20),),
                    ],
                  ),
                )
                ),
                ),
              ],),
              
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                Expanded(child: CaixaPadrao(novaCaixaPadrao: Expanded(child: const Text('Seu peso (kg)',  style: TextStyle(fontSize: 20),),
                
                ), cor: kCorDesmarcado)),
                Expanded(child: CaixaPadrao(novaCaixaPadrao: Expanded(child: const Text('Sua altura (cm)',style: TextStyle(fontSize: 20),),
                
                ), cor: kCorDesmarcado))
                
              ],),

             

              Row(children: [
                Expanded(child: CaixaPadrao(novaCaixaPadrao: 
                Expanded(child: TextFormField(controller: pesoController,keyboardType: TextInputType.number, inputFormatters: <TextInputFormatter>[
    FilteringTextInputFormatter.digitsOnly
  ],
                decoration: InputDecoration(border: OutlineInputBorder(),),style: TextStyle(fontSize: 20),
              ),
              ), cor: kCorDesmarcado)),


              Expanded(child: CaixaPadrao(novaCaixaPadrao: 
              Expanded(child: TextFormField( controller: alturaController,keyboardType: TextInputType.number, inputFormatters: <TextInputFormatter>[
    FilteringTextInputFormatter.digitsOnly
  ],
                decoration: InputDecoration(border: OutlineInputBorder()),style: TextStyle(fontSize: 20),
              ),
              ), cor: kCorDesmarcado)),
              
              ],),              
              
              
              if(mostrarBotao)
                Row(children: [
                  Expanded(child: CaixaPadrao(novaCaixaPadrao: 
                
                  Expanded(child: ElevatedButton(onPressed:(){
                
                    setState(() {
                      peso = pesoController.text;
                      altura = alturaController.text;

                      CalculadoraImc calc = CalculadoraImc(altura: altura, peso: peso);
                      resultadoIMC = calc.calcularIMC();
                      resultadoEscrito = calc.obterResultadoEscrito();
                  
                                    
                      mostrarBotao = false;

                    });

                  

                },style: ElevatedButton.styleFrom(backgroundColor: Colors.blueAccent), child: Text('Calcular IMC',style: TextStyle(fontSize: 20,color: Colors.white),), )
                ), cor: kCorDesmarcado))
            ],),

            if(!mostrarBotao)
                  Row(
                    children: [
                      Expanded(child: CaixaPadrao(novaCaixaPadrao: 
                      Expanded(child: Text('Seu IMC', textAlign: TextAlign.center ,style: TextStyle(fontSize: 15),),), cor: kCorDesmarcado))
                  ],),

            if(!mostrarBotao)
                  Row(
                    children: [
                      Expanded(child: CaixaPadrao(novaCaixaPadrao: Expanded(child: Text(resultadoIMC,  textAlign: TextAlign.center, style: TextStyle(fontWeight: FontWeight.bold,fontSize: 30),),
                  ), cor: kCorDesmarcado))
                      ],),

            if(!mostrarBotao)      
                  Row(
                    children: [
                      Expanded(child: CaixaPadrao(novaCaixaPadrao: Expanded(child: Text(resultadoEscrito,  textAlign: TextAlign.center ,style: TextStyle(fontWeight: FontWeight.bold,fontSize: 15),),
                  ), cor: kCorDesmarcado))
                      ],),
                  
            if(!mostrarBotao)
                  Row(children: [
                      Expanded(child: CaixaPadrao(novaCaixaPadrao: 
                  Expanded(child: ElevatedButton(onPressed:(){
                    setState(() {
                      mostrarBotao = true;
                    });
                  }, style: ElevatedButton.styleFrom(backgroundColor: Colors.white),child: Text('Calcular IMC novamente',style: TextStyle(color: Colors.blueAccent,fontSize: 20, fontWeight: FontWeight.bold),),
                  ))
                  , cor: kCorDesmarcado),),


                  ],)
                  






            ],
          )
          
       
          

        ),
        
      ),
      
     
    );      
  }
}