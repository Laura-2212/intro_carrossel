//Situação de Aprendizagem 01 - Carrossel de Imagens no Flutter (Stateless)
//usar uma lista de imagens para montar um carrossel no flutter
// flutter pub add carousel_slider (Biblioteca do Flutter Pub Get)

import 'package:flutter/material.dart';

void main(List<String> args) {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false, // remover a flag do debug
      home: MyApp(),
    )
  );
}

// ignore: must_be_immutable
class MyApp extends StatelessWidget {
  //remover o const
  //para usar a lista de imagens
  MyApp({super.key});

  //Lista de Imagens(Array)
  List<String> imagens = [
    "https://i.pinimg.com/736x/12/ed/26/12ed26908ddbf4eb414432a997700375.jpg",
    "https://i.pinimg.com/736x/c0/bf/5b/c0bf5b000ca0f01ecde50652c22da8fc.jpg",
    "https://i.pinimg.com/736x/87/8d/d2/878dd2b30d3a63b62a7d34c641e258bd.jpg",
    "https://i.pinimg.com/736x/23/f4/ca/23f4cabe98491927ccbfa6a222f078c3.jpg",
    "https://i.pinimg.com/736x/f9/b9/ad/f9b9ad32165c9e11817db2d46fb53b91.jpg",
    "https://i.pinimg.com/736x/f7/a4/f4/f7a4f45dc413eaa1a00f017b7d17d23d.jpg",
    "https://i.pinimg.com/736x/67/65/28/67652828432088120b9dec8124c10144.jpg",
    "https://i.pinimg.com/1200x/49/4d/7b/494d7b7f4b66961f794ef5fb9ebd0a79.jpg",
    "https://i.pinimg.com/1200x/04/68/a2/0468a2eb0d0d844cf8d7f2b482686360.jpg",
    "https://i.pinimg.com/736x/cf/bd/6b/cfbd6b0dc4377d422139017226ccca5c.jpg",
    "https://i.pinimg.com/736x/f9/46/8d/f9468d65d10c04c517584cdbe95e5dbe.jpg",
    "https://i.pinimg.com/736x/2a/b9/35/2ab935c743c3f6e31e55076145c98f87.jpg",
  ];


  //build da tela
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Galeria de Imagens"),centerTitle: true,),
      body: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          children: [
          //carrossel de imagens da Galeria

          //Galeria de Imagens
          Expanded(
            child: GridView.builder(
              //como vou montar o grid (Layout do Grid)
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3, //número de colunas
                crossAxisSpacing:8, //espaçamento entre colunas
                mainAxisSpacing: 8 //espaçamento entre linhas
                ), 
              itemCount: imagens.length, // quantidade de elementos da lista é a quantidade de elementos do grid
              //construtor do grid
              //construindo usando um foreach
              itemBuilder: (context,index)=> //arrow function
                GestureDetector(
                  onTap: () => _mostrarImagem(context,index), //método para mostrar a imagem no detalhe
                  child: ClipRRect(borderRadius: BorderRadius.circular(8), //arredodar os cantos da imagem
                  child: Image.network(imagens[index],fit: BoxFit.cover,),), 
                )
              ))

          ],

        ),
      ),
    );
  }
  
  void _mostrarImagem(BuildContext context, int index) {
    //imagen => endereço URL da Imagem
    //mpostrar imagens com mais detalhe ao ser clicada, 
    //precisa do index da imagem para buscar no array
    //showDialog => Mostrar a imagem
    showDialog(
      context: context, // contexto da tela 
      builder: (context)=>Dialog(
        child: Image.network(imagens[index]),
      ));
  }
}