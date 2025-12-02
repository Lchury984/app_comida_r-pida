import 'package:flutter/material.dart';
import 'ui/login/login_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pedidos Comida Rápida',
      debugShowCheckedModeBanner: false,
      home: const LoginPage(),
    );
  }
}

// -----------------------------------------------------------
//  PANTALLA 2 — MENÚ (ListView + GridView + Stack)
// -----------------------------------------------------------
class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  final List<String> comidas = const [
    "Hamburguesa",
    "Pizza",
    "Pollo Frito",
    "Tacos",
    "Hot Dog",
    "Papas Fritas"
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Menú"),
        backgroundColor: Colors.redAccent,
      ),
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.all(10),
            child: Text("Comidas Disponibles",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          ),
          Expanded(
            child: GridView.builder(
              itemCount: comidas.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2, crossAxisSpacing: 10, mainAxisSpacing: 10),
              itemBuilder: (context, index) {
                return Stack(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.red.shade100,
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    Align(
                      alignment: Alignment.bottomCenter,
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                            color: Colors.black54,
                            borderRadius: BorderRadius.circular(8)),
                        child: Text(
                          comidas[index],
                          style: const TextStyle(color: Colors.white),
                        ),
                      ),
                    )
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// -----------------------------------------------------------
//  PANTALLA 3 — PEDIDO (TextField + Switch + Checkbox + Radio)
// -----------------------------------------------------------
class PedidoPage extends StatefulWidget {
  const PedidoPage({super.key});

  @override
  State<PedidoPage> createState() => _PedidoPageState();
}

class _PedidoPageState extends State<PedidoPage> {
  bool incluirSalsa = false;
  bool incluirBebida = false;
  String tipoPago = "efectivo";
  final TextEditingController nombreCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Realizar Pedido"),
        backgroundColor: Colors.green,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: [
            const Text("Nombre del cliente:"),
            TextField(
              controller: nombreCtrl,
              decoration: const InputDecoration(
                hintText: "Ingrese su nombre",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),

            // SWITCH
            SwitchListTile(
              value: incluirSalsa,
              onChanged: (v) => setState(() => incluirSalsa = v),
              title: const Text("Incluir salsa extra"),
            ),

            // CHECKBOX
            CheckboxListTile(
              value: incluirBebida,
              onChanged: (v) => setState(() => incluirBebida = v!),
              title: const Text("Incluir bebida"),
            ),

            const SizedBox(height: 20),
            const Text("Tipo de pago:"),

            // RADIO BUTTONS
            RadioListTile(
              value: "efectivo",
              groupValue: tipoPago,
              onChanged: (v) => setState(() => tipoPago = v.toString()),
              title: const Text("Efectivo"),
            ),
            RadioListTile(
              value: "tarjeta",
              groupValue: tipoPago,
              onChanged: (v) => setState(() => tipoPago = v.toString()),
              title: const Text("Tarjeta"),
            ),

            const SizedBox(height: 20),

            // BOTONES
            ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Pedido enviado: ${nombreCtrl.text}")),
                );
              },
              child: const Text("Confirmar Pedido"),
            ),

            const SizedBox(height: 10),

            OutlinedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Volver"),
            ),

            TextButton(
              onPressed: () => nombreCtrl.clear(),
              child: const Text("Limpiar"),
            ),
          ],
        ),
      ),
    );
  }
}
