import 'dart:math';

class CalculadoraImc {

CalculadoraImc({required this.altura,required this.peso});

final String altura;
final String peso;
late double _imc;

late double p = double.parse(peso);
late double a = double.parse(altura);

String calcularIMC(){
  if(a == 0){
    _imc = 0;
    return _imc.toString();
  }else{
  _imc = p / pow(a/100,2);
  return _imc.toStringAsFixed(1);}
}


String obterResultadoEscrito(){
  if(_imc >= 30){
    return 'obesidade';
  }else if(_imc >= 25){
    return 'sobrepeso';
  }else if(_imc >= 18.5){
    return 'peso normal';
  }else if(_imc > 0){
    return 'abaixo do peso';
  }else{
    return 'peso ou altura informados inválidos';
  }

}


}