import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Calificaciones y opiniones',
      home: Skeleton(),
    );
  }
}

class Skeleton extends StatelessWidget {
  const Skeleton({super.key});

  Widget box(double w, double h) =>
      Container(width: w, height: h, color: Colors.black12);
  Widget bar() => Container(height: 12, color: Colors.black12);

 
  Widget build(BuildContext c) {
    return Scaffold(
      appBar: AppBar(title: const Text('Calificaciones y opiniones')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [

          Container(
            padding: const EdgeInsets.all(12),
            color: Colors.black12,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('4.0',
                    style:
                        TextStyle(fontSize: 48, fontWeight: FontWeight.bold)),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    children: [0.95, 0.75, 0.55, 0.35]
                        .map((f) => Padding(
                              padding:
                                  const EdgeInsets.symmetric(vertical: 6),
                              child: Align(
                                alignment: Alignment.centerLeft,
                                child: FractionallySizedBox(
                                  widthFactor: f,
                                  child: bar(), // barra (caja)
                                ),
                              ),
                            ))
                        .toList(),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),

          ...List.generate(
            5,
            (_) => Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(12),
              color: Colors.black12,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(children: [
                    box(36, 36),
                    const SizedBox(width: 4),
                    const Text('Guillermo Herrera'),
                  ]),
                  const SizedBox(height: 10),
                  bar(),
                  const SizedBox(height: 6),
                  bar(),
                  const SizedBox(height: 6),
                  box(180, 10),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
