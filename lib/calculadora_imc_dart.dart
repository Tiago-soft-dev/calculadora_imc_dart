import 'dart:convert';
import 'dart:io';

import 'package:calculadora_imc_dart/models/class_pessoa.dart';

void calculadoraImc(){
  print('CALCULADORA IMC:');

  print('INFORME O NOME:');
    
    String nome = "";
      
      try {
        final line = stdin.readLineSync(encoding: utf8) ?? '';
        
        if (line.isEmpty) {
          throw Exception('ENTRADA VAZIA');
        }

        nome = line.toUpperCase();
      
      } catch (e) {
        print('NOME INVÁLIDO');
      }
   
  
  print('INFORME O PESO:');
    
    double peso = 0;
  
    try {
      final line = stdin.readLineSync(encoding: utf8) ?? '';
      if (line.isEmpty) {
        throw Exception('ENTRADA INVÁLIDA');
      }
      peso = double.parse(line);
    } catch (e) {
      print('ENTRADA INVÁLIDA');
    }


  print('INFORME A ALTURA:');

    double altura = 0;
    try {
      final line = stdin.readLineSync(encoding: utf8) ?? '';
      if (line.isEmpty) {
        throw Exception('ENTRADA INVÁLIDA');
      }
      altura = double.parse(line);
    } catch (e) {
      print('ENTRADA INVÁLIDA');
    }

  var pessoa1 = Pessoa(nome, peso, altura);
  
  print('NOME: ${pessoa1.getName()}, PESO: ${pessoa1.getPeso()}, ALTURA: ${pessoa1.getAltura()}');



  double imc = peso / (altura * altura);
    if(imc < 16) 
      {print('MAGREZZA GRAVE');}
    else if((imc >= 16) && (imc < 17)) 
      {print('MAGREZA MODERADA');}
    else if((imc >= 17) && (imc < 18.5))
      {print('MAGREZA LEVE');}  
    else if((imc >= 18.5) && (imc < 25))
      {print('SAUDAVEL');}
    else if((imc >= 25) && (imc < 30)){
      print('SOBREPESO');}
    else if((imc >= 30) && (imc < 35)){
      print('OBESIDADE GRAU 1');}
    else if((imc >= 35) && (imc < 40)){
      print('OBESIDADE GRAU II (SEVERA)');}
    else {print('OBESIDADE GRAU III (SEVERA)');}
  }

