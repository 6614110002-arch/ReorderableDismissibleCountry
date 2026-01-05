import 'package:flutter/material.dart';

class Country {
  final String id;
  final String name;
  final String imageUrl;

  Country({
    required this.id,
    required this.name,
    required this.imageUrl,
  });
}

class ReorderableDismissibleCountry extends StatefulWidget {
  const ReorderableDismissibleCountry({super.key});

  @override
  State<ReorderableDismissibleCountry> createState() =>
      _ReorderableDismissibleCountryState();
}

class _ReorderableDismissibleCountryState
    extends State<ReorderableDismissibleCountry> {
  final List<Country> _countries = [
    Country(
      id: '1',
      name: 'France',
      imageUrl:
          'https://images.unsplash.com/photo-1502602898657-3e91760cbb34',
    ),
    Country(
      id: '2',
      name: 'Spain',
      imageUrl:
          'https://images.unsplash.com/photo-1509840841025-9088ba78a826',
    ),
    Country(
      id: '3',
      name: 'United States',
      imageUrl:
          'https://images.unsplash.com/photo-1494526585095-c41746248156',
    ),
    Country(
      id: '4',
      name: 'Italy',
      imageUrl:
          'https://images.unsplash.com/photo-1529260830199-42c24126f198',
    ),
    Country(
      id: '5',
      name: 'Turkey',
      imageUrl:
          'https://images.unsplash.com/photo-1527838832700-5059252407fa',
    ),
    Country(
      id: '6',
      name: 'Mexico',
      imageUrl:
          'https://images.unsplash.com/photo-1640130958313-329083b9698c?q=80&w=687&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
    ),
    Country(
      id: '7',
      name: 'United Kingdom',
      imageUrl:
          'https://images.unsplash.com/photo-1469474968028-56623f02e42e',
    ),
    Country(
      id: '8',
      name: 'Germany',
      imageUrl:
          'https://images.unsplash.com/photo-1506806732259-39c2d0268443',
    ),
    Country(
      id: '9',
      name: 'Greece',
      imageUrl:
          'https://images.unsplash.com/photo-1505739998589-00fc191ce01d',
    ),
    Country(
      id: '10',
      name: 'Thailand',
      imageUrl:
          'https://images.unsplash.com/photo-1504214208698-ea1916a2195a',
    ),
  ];

  void _onReorder(int oldIndex, int newIndex) {
    setState(() {
      if (newIndex > oldIndex) newIndex -= 1;
      final country = _countries.removeAt(oldIndex);
      _countries.insert(newIndex, country);
    });
  }

  void _removeAt(int index) {
    final country = _countries[index];
    setState(() {
      _countries.removeAt(index);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${country.name} removed')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('🌍 Top Travel Countries 2025'),
        centerTitle: true,
      ),
      body: ReorderableListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _countries.length,
        onReorder: _onReorder,
        buildDefaultDragHandles: false,
        itemBuilder: (context, index) {
          final country = _countries[index];

          return Dismissible(
            key: ValueKey(country.id),
            direction: DismissDirection.endToStart,
            onDismissed: (_) => _removeAt(index),
            background: Container(
              margin: const EdgeInsets.only(bottom: 12),
              alignment: Alignment.centerRight,
              padding: const EdgeInsets.only(right: 24),
              decoration: BoxDecoration(
                color: Colors.red,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.delete, color: Colors.white),
            ),
            child: Row(
              children: [
                // 🥇 Rank (outside card)
                SizedBox(
                  width: 40,
                  child: Text(
                    '#${index + 1}',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                Expanded(
                  child: Card(
                    margin: const EdgeInsets.only(bottom: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: ListTile(
                      contentPadding: const EdgeInsets.all(12),

                      // 🖼️ Square image
                      leading: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.network(
                          country.imageUrl,
                          width: 150,
                          height: 500,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              width: 150,
                              height: 500,
                              color: Colors.grey.shade300,
                              alignment: Alignment.center,
                              child:
                                  const Icon(Icons.image_not_supported),
                            );
                          },
                        ),
                      ),

                      title: Text(
                        country.name,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          ReorderableDragStartListener(
                            index: index,
                            child: const Icon(Icons.drag_handle),
                          ),
                          const SizedBox(width: 8),
                          IconButton(
                            icon:
                                const Icon(Icons.delete_outline),
                            onPressed: () => _removeAt(index),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
