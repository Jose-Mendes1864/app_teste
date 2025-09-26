import 'package:flutter/material.dart';

void main() { 
  // da inícioao appp___________________________________________________________________________________#####################################
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {   // StateçessWidget - sem estado, ou seja não alterar nada durante o funcionamento da aplicação -tudo que não será alterado durante a aplicação independente do usuario___________________________________________________________________________________#####################################

  const MyApp({super.key});

  @override //metodo sobrescrito - ele já ta escrito mas estamos modificando as coisas que já existe
  Widget build(BuildContext context) { //toda vez que estamos chamado o stateful le ta renderizando essa tela inicial
    return MaterialApp(
      title: 'Flutter do José',
      theme: ThemeData(
    
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'Flutterrrrrrrrrrrrrrr d ainfo-iiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiiihhhhhhhhhhhhhhhhhhhhhhh'),
    );
  }
}

class MyHomePage extends StatefulWidget { // contrário de state less, onde consegue alterar o estado de uma classe, reflete ao dinamico
  const MyHomePage({super.key, required this.title});


  final String title;

  @override //sobrescreve um metodo
  State<MyHomePage> createState() => _MyHomePageState(); //create state muda o estado que chama a classe y home page stage sempre
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() { //toda vez que eu tiver osetState significa que eu tochamando para renderizar um novo estado na minha tela
      
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) { //em flutter tudo é widget
   
    return Scaffold(  //Scafold é a esturtura da tela
      appBar: AppBar(
      
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
       
        title: Text(widget.title),
      ),
      body: Center(//corpo da pagina
      
        child: Column( //child é uma coleção; centrer significa que todas as informações tão cnetralizadas
          //todas as informações em forma de coluna (todos vão ocupar a coluna inteira tipo um display block) row seria um do lado do outro
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[ //componente de agrupamento, indicando que tera mais tde um elemento desse, uma lista
            
            
           const Text(
              'You have pushed the button this many times:',
            ),
            
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
              const Text(
              'You have pushed the button this many times:',
            ),
            
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            TextFormField( //parar criar um input
              decoration: const InputDecoration( //propriedade em que consigo decorar  a borda, o texto, fonto do texto
                labelText: "Digite algo",
                border: OutlineInputBorder()
              ),
            )
          ],
        ),
      ),
    /*  floatingActionButton: FloatingActionButton( //para criar mais de um botoa preciso agrupar para ter mais de um método
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add_a_photo), //da para mudaro formato do botão
      ),*/// This trailing comma makes auto-formatting nicer for build methods.
      floatingActionButton: Row(
        mainAxisAlignment:MainAxisAlignment.end,
        children: [
         // ai ciaria aqui
          
           FloatingActionButton( //para criar mais de um botoa preciso agrupar para ter mais de um método
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add_a_photo),
           ),
         FloatingActionButton( //para criar mais de um botoa preciso agrupar para ter mais de um método
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.accessibility_new)
         )
      ]),
    );
  }
}
