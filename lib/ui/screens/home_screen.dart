import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/hymn_provider.dart';
import '../widgets/hymn_tile.dart';
import 'reader_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<HymnProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Deftere Gimɗi'), centerTitle: false),
      body: _buildBody(context, provider),
    );
  }

  Widget _buildBody(BuildContext context, HymnProvider provider) {
    if (provider.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (provider.errorMessage != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text(provider.errorMessage!, textAlign: TextAlign.center),
        ),
      );
    }

    if (provider.hymns.isEmpty) {
      return const Center(child: Text('Aucun cantique disponible.'));
    }

    return ListView.separated(
      itemCount: provider.hymns.length,
      separatorBuilder: (_, _) => const Divider(height: 1, indent: 80),
      itemBuilder: (context, index) {
        final hymn = provider.hymns[index];
        return HymnTile(
          hymn: hymn,
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) =>
                    ReaderScreen(hymns: provider.hymns, initialIndex: index),
              ),
            );
          },
        );
      },
    );
  }
}
