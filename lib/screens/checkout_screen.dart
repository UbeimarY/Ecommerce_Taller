import 'package:ecommerse_taller/models/cart.dart';
import 'package:ecommerse_taller/state/cart_provider.dart';
import 'package:flutter/material.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = CartProvider.of(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Carrito'),
      ),
      body: AnimatedBuilder(
        animation: cart,
        builder: (context, _) {
          if (cart.items.isEmpty) {
            return const Center(child: Text('Tu carrito está vacío'));
          }
          return ListView.separated(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 120),
            itemCount: cart.items.length,
            separatorBuilder: (_, __) => const SizedBox(height: 8),
            itemBuilder: (context, index) {
              final CartLine line = cart.items[index];
              return Card(
                child: ListTile(
                  leading: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.network(
                      line.product.imageUrl,
                      width: 48,
                      height: 48,
                      fit: BoxFit.cover,
                      loadingBuilder: (context, child, progress) {
                        if (progress == null) return child;
                        return Container(
                          color: Colors.black12,
                          width: 48,
                          height: 48,
                        );
                      },
                      errorBuilder: (context, error, stack) => Container(
                        color: Colors.black12,
                        width: 48,
                        height: 48,
                        child: const Icon(Icons.image, size: 20),
                      ),
                    ),
                  ),
                  title: Text(line.product.name),
                  subtitle: Text(
                    '\$${line.product.price.toStringAsFixed(2)} x ${line.quantity} · \$${line.lineTotal.toStringAsFixed(2)}',
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.remove),
                        onPressed: () => cart.removeOne(line.product.id),
                      ),
                      Text(line.quantity.toString()),
                      IconButton(
                        icon: const Icon(Icons.add),
                        onPressed: () => cart.add(line.product),
                      ),
                    ],
                  ),
                  onLongPress: () => cart.removeAll(line.product.id),
                ),
              );
            },
          );
        },
      ),
      bottomNavigationBar: AnimatedBuilder(
        animation: cart,
        builder: (context, _) => SafeArea(
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surface,
              boxShadow: const [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 6,
                  offset: Offset(0, -3),
                )
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Subtotal'),
                      Text(
                        '\$${cart.subtotal.toStringAsFixed(2)}',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: FilledButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Pago simulado (sin funcionalidad)'),
                        ),
                      );
                    },
                    child: const Text('Pagar'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
