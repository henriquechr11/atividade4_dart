import 'dart:ffi';

class lutador {
  String nome;

  int vida;

  lutador(this.nome, this.vida);

  @override
  void executaHabilidade(int escolha, lutador alvo) {}
}

class guerreiro extends lutador {
  guerreiro(String nome, int vida) : super(nome, vida);

  @override
  void executaHabilidade(int escolha, lutador alvo) {
    if (escolha == 1) {
      print("$alvo recebeu 10 de dano");
      alvo.vida = alvo.vida - 10;
    }
    if (escolha == 2) {
      print("$alvo recebeu 25 de dano");
      alvo.vida = alvo.vida - 25;
    }
  }
}

class Mago extends lutador {
  int mana;
  Mago(String nome, int vida, this.mana) : super(nome, vida);

  @override
  void executaHabilidade(int escolha, lutador alvo) {


    if (escolha == 1) {


      print("$alvo recebeu 5 de dano");
      alvo.vida = alvo.vida - 5;


    }


    if (escolha == 2) {
      if (mana >= 20) {


        print("$alvo recebeu 40 de dano e perdeu 20 de mana ");
        alvo.vida = alvo.vida - 40;
        mana -= 20;


      }else{
        ManaInsuficienteException();
      }
    }
  }
}





void ManaInsuficienteException() {
  print("voce não tem mana suficiente ");
}

void main(List<String> arguments) {


Map <int,lutador> arena = {1:guerreiro("salmao", 100),2:Mago("nunes", 70 , 50)};


}
