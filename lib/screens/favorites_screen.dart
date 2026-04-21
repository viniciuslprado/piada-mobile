import 'package:flutter/material.dart';
import '../models/joke_model.dart';
import '../services/favorites_service.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final FavoritesService favoritesService = FavoritesService();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Favoritas'),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFFFF6EA),
              Color(0xFFFFFCF6),
            ],
          ),
        ),
        child: SafeArea(
          top: false,
          child: StreamBuilder<List<JokeModel>>(
            stream: favoritesService.getFavorites(),
            builder: (context, snapshot) {
              if (snapshot.hasError) {
                return const _FavoritesFeedback(
                  icon: Icons.error_outline_rounded,
                  title: 'Nao foi possivel abrir as favoritas',
                  message: 'Confira sua conexao e tente novamente.',
                );
              }

              if (!snapshot.hasData) {
                return const _FavoritesFeedback(
                  icon: Icons.favorite_rounded,
                  title: 'Carregando favoritas...',
                  message: 'Buscando suas piadas salvas.',
                  showLoader: true,
                );
              }

              final favorites = snapshot.data!;

              if (favorites.isEmpty) {
                return const _FavoritesFeedback(
                  icon: Icons.favorite_border_rounded,
                  title: 'Sua colecao esta vazia',
                  message:
                      'Salve uma piada na tela inicial para ela aparecer aqui.',
                );
              }

              return ListView.separated(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
                itemCount: favorites.length,
                separatorBuilder: (_, __) => const SizedBox(height: 14),
                itemBuilder: (context, index) {
                  final joke = favorites[index];

                  return Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(28),
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0x12000000),
                          blurRadius: 18,
                          offset: Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Align(
                                alignment: Alignment.centerLeft,
                                child: Chip(
                                  avatar: const Icon(
                                    Icons.sell_rounded,
                                    size: 16,
                                    color: Color(0xFFFF8C42),
                                  ),
                                  label: Text(joke.category),
                                ),
                              ),
                            ),
                            IconButton.filledTonal(
                              onPressed: () async {
                                try {
                                  await favoritesService
                                      .removeFavorite(joke.id);
                                } catch (_) {
                                  if (!context.mounted) return;

                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text(
                                        'Nao foi possivel remover a favorita.',
                                      ),
                                    ),
                                  );
                                }
                              },
                              icon: const Icon(Icons.delete_outline_rounded),
                              color: const Color(0xFF9E2A2B),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Text(
                          joke.text,
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF1A1A1A),
                            height: 1.25,
                            letterSpacing: -0.6,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }
}

class _FavoritesFeedback extends StatelessWidget {
  const _FavoritesFeedback({
    required this.icon,
    required this.title,
    required this.message,
    this.showLoader = false,
  });

  final IconData icon;
  final String title;
  final String message;
  final bool showLoader;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(32),
            boxShadow: const [
              BoxShadow(
                color: Color(0x12000000),
                blurRadius: 18,
                offset: Offset(0, 10),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                height: 72,
                width: 72,
                decoration: BoxDecoration(
                  color: const Color(0xFFFFECDD),
                  borderRadius: BorderRadius.circular(22),
                ),
                child: Icon(
                  icon,
                  size: 36,
                  color: const Color(0xFFFF8C42),
                ),
              ),
              const SizedBox(height: 18),
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF10214D),
                ),
              ),
              const SizedBox(height: 10),
              Text(
                message,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 15,
                  color: Color(0xFF5B6478),
                  height: 1.4,
                ),
              ),
              if (showLoader) ...[
                const SizedBox(height: 18),
                const CircularProgressIndicator(),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
