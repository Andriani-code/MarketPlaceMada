import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:marketplacemada/core/app_export.dart';
import 'package:marketplacemada/features/admin/presentation/bloc/admin_bloc.dart';
import 'package:marketplacemada/features/admin/presentation/bloc/admin_event.dart';
import 'package:marketplacemada/features/admin/presentation/bloc/admin_state.dart';

class AdminCategoriesScreen extends StatefulWidget {
  const AdminCategoriesScreen({super.key});

  @override
  State<AdminCategoriesScreen> createState() => _AdminCategoriesScreenState();
}

class _AdminCategoriesScreenState extends State<AdminCategoriesScreen> {
  @override
  void initState() {
    super.initState();
    context.read<AdminBloc>().add(LoadAdminCategories());
  }

  void _showFormDialog({Map<String, dynamic>? category}) {
    final nomCtrl = TextEditingController(text: category?['nom'] as String? ?? '');
    final descCtrl = TextEditingController(text: category?['description'] as String? ?? '');
    final iconCtrl = TextEditingController(text: category?['icon_name'] as String? ?? '');
    final colorCtrl = TextEditingController(text: category?['color'] as String? ?? '#2A5F2A');

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(category != null ? 'Modifier catégorie' : 'Nouvelle catégorie'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(controller: nomCtrl, decoration: const InputDecoration(labelText: 'Nom', border: OutlineInputBorder()),),
              const SizedBox(height: 10),
              TextField(controller: descCtrl, decoration: const InputDecoration(labelText: 'Description', border: OutlineInputBorder()), maxLines: 2),
              const SizedBox(height: 10),
              TextField(controller: iconCtrl, decoration: const InputDecoration(labelText: 'Icon name', border: OutlineInputBorder()),),
              const SizedBox(height: 10),
              TextField(controller: colorCtrl, decoration: const InputDecoration(labelText: 'Couleur (hex)', border: OutlineInputBorder()),),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Annuler')),
          ElevatedButton(
            onPressed: () {
              final data = {
                'nom': nomCtrl.text,
                'description': descCtrl.text,
                'icon_name': iconCtrl.text.isNotEmpty ? iconCtrl.text : 'category',
                'color': colorCtrl.text.isNotEmpty ? colorCtrl.text : '#2A5F2A',
              };
              Navigator.pop(ctx);
              if (category != null) {
                context.read<AdminBloc>().add(UpdateCategory(id: category['id_categorie'] as int, data: data));
              } else {
                context.read<AdminBloc>().add(CreateCategory(data));
              }
            },
            child: Text(category != null ? 'Modifier' : 'Créer'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundLight,
      appBar: AppBar(
        title: const Text('Catégories', style: TextStyle(fontWeight: FontWeight.w800)),
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF1A1A1A),
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => _showFormDialog(),
          ),
        ],
      ),
      body: BlocConsumer<AdminBloc, AdminState>(
        listener: (context, state) {
          if (state is AdminError) {
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.message)));
          }
          if (state is AdminActionSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.message)));
          }
        },
        builder: (context, state) {
          if (state is AdminLoading && state is! AdminCategoriesLoaded) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is AdminCategoriesLoaded) {
            final categories = state.categories;
            if (categories.isEmpty) {
              return const Center(child: Text('Aucune catégorie'));
            }
            return RefreshIndicator(
              onRefresh: () async => context.read<AdminBloc>().add(LoadAdminCategories()),
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: categories.length,
                itemBuilder: (context, index) => _buildCategoryCard(categories[index]),
              ),
            );
          }
          if (state is AdminLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }

  Widget _buildCategoryCard(Map<String, dynamic> cat) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withAlpha(8), blurRadius: 6, offset: const Offset(0, 2))],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        leading: Container(
          width: 44, height: 44,
          decoration: BoxDecoration(color: AppTheme.primaryContainer, borderRadius: BorderRadius.circular(12)),
          child: Center(child: CustomIconWidget(iconName: cat['icon_name'] as String? ?? 'category', color: AppTheme.primary, size: 22)),
        ),
        title: Text(cat['nom'] as String? ?? '', style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
        subtitle: cat['description'] != null && (cat['description'] as String).isNotEmpty
            ? Text(cat['description'] as String, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 12, color: Color(0xFF888888)))
            : null,
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(icon: const Icon(Icons.edit, size: 18), color: AppTheme.primary, onPressed: () => _showFormDialog(category: cat)),
            IconButton(icon: const Icon(Icons.delete, size: 18), color: AppTheme.error, onPressed: () {
              showDialog(
                context: context,
                builder: (ctx) => AlertDialog(
                  title: const Text('Supprimer ?'),
                  content: Text('Supprimer la catégorie "${cat['nom']}" ?'),
                  actions: [
                    TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Annuler')),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.pop(ctx);
                        context.read<AdminBloc>().add(DeleteCategory(cat['id_categorie'] as int));
                      },
                      style: ElevatedButton.styleFrom(backgroundColor: AppTheme.error),
                      child: const Text('Supprimer'),
                    ),
                  ],
                ),
              );
            }),
          ],
        ),
        onTap: () => _showFormDialog(category: cat),
      ),
    );
  }
}