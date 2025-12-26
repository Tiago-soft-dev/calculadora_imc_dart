class Pessoa {
  //atributos
  String _nome = "";
  double _peso = 0;
  double _altura = 0;

  //construtor
  Pessoa(String nome, double peso, double altura){
    _nome = nome;
    _peso = peso;
    _altura = altura;
  } 

  String? getName() => _nome;
  

  double? getPeso(){
    return _peso;
  }

  double? getAltura(){
    return _altura;
  }

  void setNome(String nome) => _nome = nome;
  
  void setPeso(double peso) => _peso = peso;

  void setAltura(double altura) => _altura = altura;

  
}