import 'package:flutter/material.dart';
import '../models/joke_model.dart';
import '../services/favorites_service.dart';
import '../services/joke_service.dart';
import 'favorites_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final JokeService _jokeService = JokeService();
  final FavoritesService _favoritesService = FavoritesService();

  JokeModel? currentJoke;
  bool isLoading = false;
  String? errorMessage;

  Future<void> loadJoke() async {
    if (!mounted) return;

    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      final joke = await _jokeService.fetchJoke();
      if (!mounted) return;

      setState(() {
        currentJoke = joke;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        errorMessage = _friendlyErrorMessage(e);
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(errorMessage!)),
      );
    } finally {
      if (!mounted) return;

      setState(() {
        isLoading = false;
      });
    }
  }

  String _friendlyErrorMessage(Object error) {
    final message = error.toString();
    if (message.contains('traduzir') || message.contains('traducao')) {
      return 'Nao foi possivel traduzir a piada agora.';
    }

    return 'Nao foi possivel carregar a piada.';
  }

  Future<void> saveFavorite() async {
    if (currentJoke == null) return;

    try {
      await _favoritesService.saveFavorite(currentJoke!);
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Piada salva nos favoritos!')),
      );
    } catch (_) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Nao foi possivel salvar a piada nos favoritos.'),
        ),
      );
    }
  }

  @override
  void initState() {
    super.initState();
    loadJoke();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text('LaughBox'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: IconButton.filledTonal(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const FavoritesScreen(),
                  ),
                );
              },
              icon: const Icon(Icons.favorite_rounded),
            ),
          ),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFFFFF5E7),
              Color(0xFFFFE4CC),
              Color(0xFFE5EEFF),
            ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 110),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(32),
                    gradient: const LinearGradient(
                      colors: [Color(0xFF1F3C88), Color(0xFF355CC9)],
                    ),
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0x331F3C88),
                        blurRadius: 24,
                        offset: Offset(0, 14),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        height: 52,
                        width: 52,
                        decoration: BoxDecoration(
                          color: const Color(0x33FFFFFF),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: const Icon(
                          Icons.theater_comedy_rounded,
                          color: Colors.white,
                          size: 28,
                        ),
                      ),
                      const SizedBox(height: 18),
                      const Text(
                        'Uma piada nova para mudar o humor do dia.',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 28,
                          fontWeight: FontWeight.w800,
                          height: 1.1,
                          letterSpacing: -1,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  'Piada do momento',
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                    color: const Color(0xFF10214D),
                  ),
                ),
                const SizedBox(height: 12),
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 250),
                  child: _buildContent(theme),
                ),
              ],
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: loadJoke,
        icon: const Icon(Icons.refresh_rounded),
        label: const Text('Nova piada'),
      ),
    );
  }

  Widget _buildContent(ThemeData theme) {
    if (isLoading) {
      return const _StatusCard(
        key: ValueKey('loading'),
        icon: Icons.hourglass_top_rounded,
        title: 'Carregando humor...',
        message: 'Estamos buscando uma nova piada para voce.',
        showLoader: true,
      );
    }

    if (errorMessage != null) {
      return _StatusCard(
        key: const ValueKey('error'),
        icon: Icons.sentiment_dissatisfied_rounded,
        title: 'Algo deu errado',
        message: errorMessage!,
        action: ElevatedButton.icon(
          onPressed: loadJoke,
          icon: const Icon(Icons.refresh_rounded),
          label: const Text('Tentar novamente'),
        ),
      );
    }

    if (currentJoke == null) {
      return _StatusCard(
        key: const ValueKey('empty'),
        icon: Icons.lightbulb_outline_rounded,
        title: 'Nenhuma piada carregada',
        message: 'Toque no botao abaixo para buscar a primeira.',
        action: ElevatedButton.icon(
          onPressed: loadJoke,
          icon: const Icon(Icons.play_arrow_rounded),
          label: const Text('Buscar piada'),
        ),
      );
    }

    return Container(
      key: const ValueKey('joke'),
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(32),
        boxShadow: const [
          BoxShadow(
            color: Color(0x14000000),
            blurRadius: 20,
            offset: Offset(0, 12),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 12,
            runSpacing: 12,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFE7D1),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: const Icon(
                  Icons.auto_awesome_rounded,
                  color: Color(0xFFFF8C42),
                ),
              ),
              Chip(label: Text(currentJoke!.category)),
            ],
          ),
          const SizedBox(height: 22),
          Text(
            currentJoke!.text,
            style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w800,
              height: 1.25,
              color: Color(0xFF1A1A1A),
              letterSpacing: -0.7,
            ),
          ),
          const SizedBox(height: 22),
          const Text(
            'Gostou dessa? Salve para ler depois.',
            style: TextStyle(
              fontSize: 15,
              color: Color(0xFF5B6478),
              height: 1.4,
            ),
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: saveFavorite,
                  icon: const Icon(Icons.favorite_rounded),
                  label: const Text('Salvar'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatusCard extends StatelessWidget {
  const _StatusCard({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
    this.action,
    this.showLoader = false,
  });

  final IconData icon;
  final String title;
  final String message;
  final Widget? action;
  final bool showLoader;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(32),
        boxShadow: const [
          BoxShadow(
            color: Color(0x14000000),
            blurRadius: 20,
            offset: Offset(0, 12),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            height: 68,
            width: 68,
            decoration: BoxDecoration(
              color: const Color(0xFFFFEBDD),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Icon(icon, color: const Color(0xFFFF8C42), size: 34),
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
            const SizedBox(height: 20),
            const CircularProgressIndicator(),
          ],
          if (action != null) ...[
            const SizedBox(height: 22),
            action!,
          ],
        ],
      ),
    );
  }
}
