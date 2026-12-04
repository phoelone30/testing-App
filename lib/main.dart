import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: 'My Test App', color: Colors.blue, home: Body());
  }
}

class Body extends StatelessWidget {
  List<String> list = List<String>.generate(10, (index) => 'Item $index');

  String? query = '', selectedResult = '';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Customer App'),
        leading: IconButton(
          icon: const Icon(Icons.search),

          onPressed: () {
            showSearch(context: context, delegate: DataSearchDelegate(list));
          },
        ),
      ),

      body: Center(
        child: ListView.builder(
          itemCount: 10,
          itemBuilder: (BuildContext context, int index) {
            return Card(
              color: Colors.deepOrange,
              shape: Border.all(),
              margin: const EdgeInsets.all(8.0),
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pushNamed(context, '/second');
                },
                child: const Text('Item'),
              ),
            );
          },
        ),
      ),
    );
  }
}

class DataSearchDelegate extends SearchDelegate<String> {
  DataSearchDelegate(this.items);

  final List<String> items;

  List<String> get _matches => items
      .where((item) => item.toLowerCase().contains(query.toLowerCase()))
      .toList();

  @override
  List<Widget> buildActions(BuildContext context) => [
    IconButton(icon: const Icon(Icons.clear), onPressed: () => query = ''),
  ];

  @override
  Widget buildLeading(BuildContext context) => IconButton(
    icon: const Icon(Icons.arrow_back),
    onPressed: () => close(context, ''),
  );

  @override
  Widget buildResults(BuildContext context) => _buildItemList(context);

  @override
  Widget buildSuggestions(BuildContext context) => _buildItemList(context);

  Widget _buildItemList(BuildContext context) {
    final matches = _matches;
    return ListView.builder(
      itemCount: matches.length,
      itemBuilder: (context, index) {
        final item = matches[index];
        return ListTile(title: Text(item), onTap: () => close(context, item));
      },
    );
  }
}
