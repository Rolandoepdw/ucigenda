import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ucigenda/core/ui/style/app_dimensions.dart';
import 'package:ucigenda/core/ui/widgets/ucigenda_drawer.dart';
import 'package:ucigenda/modules/templates/domain/entities/task_template_filter_criteria.dart';
import 'package:ucigenda/modules/templates/domain/entities/task_template_sort_criteria.dart';
import 'package:ucigenda/modules/templates/presentation/blocs/task_template_list/task_template_list_cubit.dart';
import 'package:ucigenda/modules/templates/presentation/blocs/task_template_list/task_template_list_state.dart';
import 'package:ucigenda/modules/templates/presentation/pages/task_template_create_page.dart';
import 'package:ucigenda/modules/templates/presentation/widgets/task_template_filter_dialog.dart';
import 'package:ucigenda/modules/templates/presentation/widgets/task_template_sort_dialog.dart';

class TaskTemplateListPage extends StatefulWidget {
  static const routeName = '/task-templates';

  const TaskTemplateListPage({super.key});

  @override
  State<TaskTemplateListPage> createState() => _TaskTemplateListPageState();
}

class _TaskTemplateListPageState extends State<TaskTemplateListPage> {
  late TextEditingController _searchController;
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
    // Initial fetch of templates
    context.read<TaskTemplateListCubit>().fetchTemplates();
  }

  @override
  void dispose() {
    _searchController.dispose();
    _debounce?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Plantillas'),
        actionsPadding: const EdgeInsets.symmetric(
          horizontal: AppDimensions.paddingXS,
        ),
        actions: [
          SearchBar(
            constraints: const BoxConstraints(
              maxWidth: 360,
              minWidth: 120,
              maxHeight: 44,
              minHeight: 40,
            ),
            controller: _searchController,
            elevation: const WidgetStatePropertyAll(0),
            padding: const WidgetStatePropertyAll(
              EdgeInsetsGeometry.symmetric(horizontal: AppDimensions.paddingS),
            ),
            leading: const Icon(Icons.search_outlined),
            hintText: 'Buscar plantillas...',
            onChanged: (query) {
              if (_debounce?.isActive ?? false) _debounce?.cancel();
              _debounce = Timer(const Duration(milliseconds: 500), () {
                context.read<TaskTemplateListCubit>().setQuery(query);
              });
            },
          ),
          const SizedBox(width: AppDimensions.paddingXS),
          IconButton(
            icon: const Icon(Icons.filter_alt_outlined),
            onPressed: () async {
              final cubit = context.read<TaskTemplateListCubit>();
              final currentCriteria =
                  cubit.filterCriteria; // Access current criteria
              final newCriteria = await showDialog<TaskTemplateFilterCriteria>(
                context: context,
                builder: (context) =>
                    TaskTemplateFilterDialog(currentCriteria: currentCriteria),
              );
              if (newCriteria != null) {
                cubit.fetchTemplates(criteria: newCriteria);
              }
            },
          ),
          IconButton(
            icon: const Icon(Icons.sort_outlined),
            onPressed: () async {
              final cubit = context.read<TaskTemplateListCubit>();
              final currentSortCriteria =
                  cubit.sortCriteria; // Access current sort criteria
              final newSortCriteria =
                  await showDialog<TaskTemplateSortCriteria>(
                    context: context,
                    builder: (context) => TaskTemplateSortDialog(
                      currentSortCriteria: currentSortCriteria,
                    ),
                  );
              if (newSortCriteria != null) {
                cubit.fetchTemplates(sortCriteria: newSortCriteria);
              }
            },
          ),
          IconButton(
            icon: const Icon(Icons.clear_outlined),
            onPressed: () {
              _searchController.clear();
              context.read<TaskTemplateListCubit>().clearFilters();
            },
          ),
        ],
      ),
      drawer: const UCIgendaDrawer(),
      body: BlocBuilder<TaskTemplateListCubit, TaskTemplateListState>(
        builder: (context, state) {
          if (state is TaskTemplateListInitial) {
            // The fetch is called from MultiBlocProvider, so we can show a generic loading indicator here.
            return const Center(child: CircularProgressIndicator());
          } else if (state is TaskTemplateListLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is TaskTemplateListError) {
            return Center(child: Text(state.message));
          } else if (state is TaskTemplateListLoaded) {
            if (state.templates.isEmpty) {
              return const Center(child: Text('No hay plantillas. ¡Crea una!'));
            }
            return ListView.builder(
              itemCount: state.templates.length,
              itemBuilder: (context, index) {
                final template = state.templates[index];
                return Card(
                  child: ListTile(
                    title: Text(template.title),
                    subtitle: Text(template.rrule.toString()),
                    trailing: const Icon(Icons.arrow_forward_ios_outlined),
                    onTap: () async {},
                  ),
                );
              },
            );
          }
          return const Center(child: Text('Estado no reconocido'));
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).pushNamed(TaskTemplateCreatePage.routeName);
        },
        child: const Icon(Icons.add_outlined),
      ),
    );
  }
}
