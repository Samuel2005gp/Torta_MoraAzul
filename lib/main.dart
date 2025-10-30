import 'package:flutter/material.dart';

void main() => runApp(const TortaMoraApp());

class TortaMoraApp extends StatelessWidget {
  const TortaMoraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Torta de mora azul',
      theme: ThemeData(primarySwatch: Colors.purple),
      home: const TortaMoraScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class TortaMoraScreen extends StatelessWidget {
  const TortaMoraScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Estilo de texto general
    const descTextStyle = TextStyle(
      color: Colors.black87,
      fontSize: 16,
      height: 1.5,
    );

    // Sección inferior (íconos)
    final iconList = DefaultTextStyle.merge(
      style: descTextStyle,
      child: Container(
        padding: const EdgeInsets.all(20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Column(
              children: const [
                Icon(Icons.kitchen, color: Colors.purple),
                SizedBox(height: 8),
                Text('Preparación:'),
                Text('25 min'),
              ],
            ),
            Column(
              children: const [
                Icon(Icons.timer, color: Colors.purple),
                SizedBox(height: 8),
                Text('Tiempo de cocción:'),
                Text('1 hr'),
              ],
            ),
            Column(
              children: const [
                Icon(Icons.restaurant, color: Colors.purple),
                SizedBox(height: 8),
                Text('Porciones:'),
                Text('4–6'),
              ],
            ),
          ],
        ),
      ),
    );

    // Fila de estrellas y texto
    final ratings = Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: const [
            Icon(Icons.star, color: Colors.purple),
            Icon(Icons.star, color: Colors.purple),
            Icon(Icons.star, color: Colors.purple),
            Icon(Icons.star, color: Colors.purple),
            Icon(Icons.star_half, color: Colors.purple),
          ],
        ),
        const SizedBox(width: 10),
        const Text('170 Reseñas', style: TextStyle(fontSize: 16)),
      ],
    );

    // Columna izquierda (texto)
    final leftColumn = Container(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            'Torta de mora azul',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
          ),
          const SizedBox(height: 10),
          const Text(
            'La torta de mora azul es un exquisito postre que combina la suavidad de un bizcocho esponjoso '
            'con el sabor dulce y ligeramente ácido de las moras azules frescas. '
            'Su textura cremosa y su aroma frutal la convierten en una delicia irresistible, '
            'perfecta para acompañar una tarde de café o celebrar una ocasión especial. '
            'Coronada con un delicado glaseado y moras enteras, es tan bella como deliciosa.',
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 15),
          ratings,
          const SizedBox(height: 15),
          iconList,
        ],
      ),
    );

    // Imagen (lado derecho)
    final rightImage = Expanded(
      child: ClipRRect(
        borderRadius: const BorderRadius.only(
          topRight: Radius.circular(12),
          bottomRight: Radius.circular(12),
        ),
        child: Image.asset(
          'assets/images/torta.jpg', // 👈 Asegúrate que esta ruta exista
          fit: BoxFit.cover,
          height: 350,
        ),
      ),
    );

    // Estructura final: Row con columna izquierda + imagen derecha
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(title: const Text('Torta de mora azul')),
      body: Center(
        child: Container(
          margin: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: const [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 6,
                offset: Offset(2, 2),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(flex: 1, child: leftColumn),
              rightImage,
            ],
          ),
        ),
      ),
    );
  }
}
