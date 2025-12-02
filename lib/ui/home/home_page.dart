// ...existing code...
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool delivery = false;
  bool extraSalsa = false;
  String tamano = "mediano";
  final List<String> cart = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Menú de Pedidos"),
        actions: [
          IconButton(
            onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Carrito abierto (demo)')),
            ),
            icon: const Icon(Icons.shopping_cart),
          )
        ],
      ),

      drawer: Drawer(
        child: ListView(
          children: [
            const DrawerHeader(
              child: Text("Opciones", style: TextStyle(fontSize: 24)),
            ),
            ListTile(
              title: const Text("Perfil"),
              onTap: () => Navigator.of(context).pop(),
            ),
            ListTile(
              title: const Text("Pedidos"),
              onTap: () => Navigator.of(context).pop(),
            ),
          ],
        ),
      ),

      body: Column(
        children: [
          // HEADER con botones (Row + Elevated/Text/Outlined)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Row(
              children: [
                Flexible(
                  fit: FlexFit.loose,
                  child: ElevatedButton(
                    onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Orden rápida'))),
                    child: const Text('Ordenar'),
                  ),
                ),
                const SizedBox(width: 8),
                Flexible(
                  fit: FlexFit.loose,
                  child: TextButton(
                    onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Favoritos'))),
                    child: const Text('Favoritos'),
                  ),
                ),
                const SizedBox(width: 8),
                Flexible(
                  fit: FlexFit.loose,
                  child: OutlinedButton(
                    onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Filtros'))),
                    child: const Text('Filtros'),
                  ),
                ),
                const Spacer(),
                const Icon(Icons.fastfood),
              ],
            ),
          ),

          // OPCIONES DE PEDIDO (Flexible + Padding + Column con Switch/Checkbox/Radio)
          Flexible(
            flex: 0,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                children: [
                  Row(
                    children: [
                      const Icon(Icons.delivery_dining),
                      const SizedBox(width: 8),
                      const Text('Opciones'),
                    ],
                  ),
                  const SizedBox(height: 8),
                  SwitchListTile(
                    title: const Text("¿Delivery?"),
                    value: delivery,
                    onChanged: (v) => setState(() => delivery = v),
                  ),
                  CheckboxListTile(
                    title: const Text("Extra salsa"),
                    value: extraSalsa,
                    onChanged: (v) => setState(() => extraSalsa = v!),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text("Tamaño"),
                      RadioListTile<String>(
                        title: const Text("Mediano"),
                        value: "mediano",
                        groupValue: tamano,
                        onChanged: (v) => setState(() => tamano = v!),
                      ),
                      RadioListTile<String>(
                        title: const Text("Grande"),
                        value: "grande",
                        groupValue: tamano,
                        onChanged: (v) => setState(() => tamano = v!),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // GRID DE PRODUCTOS (Expanded + GridView + Stack + Container + Align/Center)
          Expanded(
            child: GridView.count(
              padding: const EdgeInsets.all(12),
              crossAxisCount: 2,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              children: [
                _producto("Hamburguesa"),
                _producto("Pizza"),
                _producto("Tacos"),
                _producto("Hot Dog"),
              ],
            ),
          ),

          // LISTA HORIZONTAL DE RECIENTES (SizedBox + ListView horizontal)
          SizedBox(
            height: 120,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              children: [
                _recentItem('Combo A'),
                _recentItem('Combo B'),
                _recentItem('Combo C'),
                _recentItem('Combo D'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _producto(String nombre) {
    return Stack(
      children: [
        Container(
          decoration: BoxDecoration(
            color: Colors.grey[900],
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        Center(
          child: Text(
            nombre,
            style: const TextStyle(fontSize: 18),
          ),
        ),
        // fila con botones encima (Row)
        Align(
          alignment: Alignment.topRight,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                onPressed: () {
                  setState(() => cart.add(nombre));
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('$nombre agregado al carrito')));
                },
                icon: const Icon(Icons.add_shopping_cart, color: Colors.white),
              ),
              IconButton(
                onPressed: () => showDialog(
                  context: context,
                  builder: (_) => AlertDialog(
                    title: Text(nombre),
                    content: const Text('Descripción del producto.'),
                    actions: [
                      TextButton(onPressed: () => Navigator.of(context).pop(), child: const Text('Cerrar')),
                      OutlinedButton(onPressed: () => Navigator.of(context).pop(), child: const Text('Agregar')),
                    ],
                  ),
                ),
                icon: const Icon(Icons.info_outline, color: Colors.white),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _recentItem(String title) {
    return Container(
      width: 140,
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.orange[700],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          const Text('Descripción corta', style: TextStyle(fontSize: 12)),
          const Spacer(),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              ElevatedButton(onPressed: () {}, child: const Text('Pedir')),
            ],
          )
        ],
      ),
    );
  }
}
// ...existing code...