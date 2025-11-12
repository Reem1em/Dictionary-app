import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'favorites_screen.dart';
import 'cubit/dictionary_cubit.dart';
import 'cubit/dictionary_state.dart';
import 'cubit/favorites_cubit.dart';

class DictionaryScreen extends StatefulWidget {
  const DictionaryScreen({super.key});

  @override
  State<DictionaryScreen> createState() => _DictionaryScreenState();
}

class _DictionaryScreenState extends State<DictionaryScreen> {
  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final dictionaryCubit = context.read<DictionaryCubit>();
    final favoritesCubit = context.read<FavoritesCubit>();

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text(
          "English Dictionary",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const FavoritesScreen()),
              );
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                hintText: "Enter a word",
                border: OutlineInputBorder(),
                suffixIcon: Icon(Icons.search),
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                final word = _controller.text.trim();
                if (word.isNotEmpty) {
                  dictionaryCubit.getWord(word);
                }
              },
              child: const Text("Search"),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: BlocBuilder<DictionaryCubit, DictionaryState>(
                builder: (context, state) {
                  if (state is DictionaryLoading) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (state is DictionarySuccess) {
                    return SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Card(
                            color: const Color.fromARGB(255, 226, 246, 255),
                            child: ListTile(
                              title: const Text("Word"),
                              subtitle: Text(state.word),
                            ),
                          ),
                          Card(
                            color: const Color.fromARGB(255, 225, 155, 158),
                            child: ListTile(
                              title: const Text("Meaning"),
                              subtitle: Text(state.meaning),
                            ),
                          ),
                          Card(
                            color: Colors.deepPurple.shade100,
                            child: ListTile(
                              title: const Text("Example"),
                              subtitle: Text(state.example),
                            ),
                          ),
                          const SizedBox(height: 10),
                          ElevatedButton(
                            onPressed: () {
                              favoritesCubit.addFavorite(state.word);
                            },
                            child: const Text("Add to Favorites"),
                          ),
                        ],
                      ),
                    );
                  } else if (state is DictionaryFailure) {
                    return Center(
                      child: Text(
                        state.error,
                        style: const TextStyle(color: Colors.red),
                      ),
                    );
                  }
                  return Container();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}