import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ucigenda/core/ui/style/app_dimensions.dart';
import 'package:ucigenda/core/ui/widgets/ucigenda_drawer.dart';
import 'package:ucigenda/modules/templates/domain/entities/task_template_sort_criteria.dart';
import 'package:ucigenda/modules/templates/presentation/blocs/task_template_list/task_template_list_cubit.dart';
import 'package:ucigenda/modules/templates/presentation/blocs/task_template_list/task_template_list_state.dart';
import 'package:ucigenda/modules/templates/presentation/pages/task_template_form_page.dart';

// Enum to represent filter options for the PopupMenuButton
enum FilterOption { all, active, archived }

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
          PopupMenuButton<FilterOption>(
            onSelected: (FilterOption selectedOption) {
              if (selectedOption == FilterOption.all) {
                context.read<TaskTemplateListCubit>().clearNonQueryFilters();
              } else {
                bool? isActiveValue;
                if (selectedOption == FilterOption.active) {
                  isActiveValue = true;
                } else if (selectedOption == FilterOption.archived) {
                  isActiveValue = false;
                }
                context.read<TaskTemplateListCubit>().setIsActiveFilter(
                  isActiveValue,
                );
              }
            },
            itemBuilder: (BuildContext context) =>
                <PopupMenuEntry<FilterOption>>[
                  const PopupMenuItem<FilterOption>(
                    value: FilterOption.all,
                    child: Text('Todas'),
                  ),
                  const PopupMenuItem<FilterOption>(
                    value: FilterOption.active,
                    child: Text('Activas'),
                  ),
                  const PopupMenuItem<FilterOption>(
                    value: FilterOption.archived,
                    child: Text('Archivadas'),
                  ),
                ],
            icon: const Icon(Icons.filter_list_outlined),
          ),
          PopupMenuButton<TaskTemplateSortCriteria>(
            onSelected: (TaskTemplateSortCriteria sortCriteria) {
              context.read<TaskTemplateListCubit>().setSortCriteria(
                sortCriteria,
              );
            },
            itemBuilder: (BuildContext context) =>
                <PopupMenuEntry<TaskTemplateSortCriteria>>[
                  const PopupMenuItem<TaskTemplateSortCriteria>(
                    value: TaskTemplateSortCriteria(
                      sortBy: TaskTemplateSortBy.title,
                    ),
                    child: Text('Título (A-Z)'),
                  ),
                  const PopupMenuItem<TaskTemplateSortCriteria>(
                    value: TaskTemplateSortCriteria(
                      sortBy: TaskTemplateSortBy.title,
                      sortDirection: SortDirection.desc,
                    ),
                    child: Text('Título (Z-A)'),
                  ),
                  const PopupMenuItem<TaskTemplateSortCriteria>(
                    value: TaskTemplateSortCriteria(
                      sortBy: TaskTemplateSortBy.date,
                    ),
                    child: Text('Fecha (Antiguo-Nuevo)'),
                  ),
                  const PopupMenuItem<TaskTemplateSortCriteria>(
                    value: TaskTemplateSortCriteria(
                      sortBy: TaskTemplateSortBy.date,
                      sortDirection: SortDirection.desc,
                    ),
                    child: Text('Fecha (Nuevo-Antiguo)'),
                  ),
                ],
            icon: const Icon(Icons.sort_outlined),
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
                    subtitle: Text(template.description ?? 'Sin descripción'),
                    trailing: const Icon(Icons.arrow_forward_ios_outlined),
                    onTap: () async {
                      final cubit = context.read<TaskTemplateListCubit>();
                      await Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => TaskTemplateFormPage(
                            templateId: template.taskTemplateId,
                          ),
                        ),
                      );
                      // Refresh the list after returning from the form page
                      if (mounted) {
                        cubit.fetchTemplates();
                      }
                    },
                  ),
                );
              },
            );
          }
          return const Center(child: Text('Estado no reconocido'));
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final cubit = context.read<TaskTemplateListCubit>();
          await Navigator.of(context).pushNamed(TaskTemplateFormPage.routeName);
          // Refresh the list after returning from the form page
          if (mounted) {
            cubit.fetchTemplates();
          }
        },
        child: const Icon(Icons.add_outlined),
      ),
    );
  }
}
