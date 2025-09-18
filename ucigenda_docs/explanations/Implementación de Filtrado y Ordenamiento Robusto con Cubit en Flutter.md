---
created:
  - 2025-09-16 04:49
aliases:
tags:
  - note
  - takeNote
  - learn
  - programming
  - Flutter
  - BloC
---
---  
## 1. Introducción
  
En aplicaciones modernas, la capacidad de filtrar, buscar y ordenar datos de manera eficiente es crucial para la experiencia del usuario. Un sistema robusto no solo mejora la usabilidad, sino que también optimiza el rendimiento al cargar y presentar solo los datos relevantes. En este documento, exploraremos cómo implementar un sistema de filtrado y ordenamiento "básico pero robusto" utilizando el patrón `Cubit` de `bloc` en Flutter, aplicando los principios de separación de intereses y operaciones en la capa de datos.  
  
El enfoque principal es:  
*   **Filtrado y Ordenamiento en la Capa de Datos**: Aplicar los criterios de filtro y ordenamiento directamente en la consulta a la base de datos (o API), asegurando que solo los datos necesarios sean cargados en memoria y en el orden correcto.  
*   **`FilterCriteria` y `SortCriteria`**: Utilizar objetos dedicados para encapsular todos los posibles parámetros de filtro y ordenamiento, facilitando su paso entre capas y su gestión.  
*   **`Cubit`**: Gestionar el estado de los filtros, el ordenamiento y la carga de datos de forma reactiva, manteniendo la lógica de negocio separada de la UI.  
  
Utilizaremos un caso de ejemplo sencillo: una aplicación para listar productos, donde se pueden buscar por nombre/descripción, filtrar por disponibilidad, rango de precios y categoría, y ordenar por nombre o precio.  
  
## 2. Definición de la Entidad (Ejemplo: `Product`)  
  
Primero, definimos nuestra entidad de datos. Esta entidad representará un elemento en nuestra lista que queremos filtrar y ordenar. Para este ejemplo, usaremos una entidad `Product`.  
  
```dart  
// lib/domain/entities/product.dart
import 'package:equatable/equatable.dart';

class Product extends Equatable {
  final String id;
  final String name;
  final String description;
  final double price;
  final String category;
  final bool isAvailable;

  const Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.category,
    required this.isAvailable,
  });

  @override
  List<Object?> get props => [
    id,
    name,
    description,
    price,
    category,
    isAvailable,
  ];

  Product copyWith({
    String? id,
    String? name,
    String? description,
    double? price,
    String? category,
    bool? isAvailable,
  }) {
    return Product(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      price: price ?? this.price,
      category: category ?? this.category,
      isAvailable: isAvailable ?? this.isAvailable,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      'category': category,
      'isAvailable': isAvailable ? 1 : 0,
    };
  }

  factory Product.fromMap(Map<String, dynamic> map) {
    return Product(
      id: map['id'] as String,
      name: map['name'] as String,
      description: map['description'] as String,
      price: map['price'] as double,
      category: map['category'] as String,
      isAvailable: (map['isAvailable'] as int) == 1,
    );
  }
}
```  
  
## 3. Definición de los Criterios de Filtro (`ProductFilterCriteria`)  
  
Esta clase es fundamental. Encapsula todos los parámetros que se pueden usar para filtrar la lista de productos. Es inmutable y utiliza el patrón `_Sentinel` en su método `copyWith` para permitir que los campos nulos se establezcan explícitamente en `null`, lo cual es crucial para "limpiar" filtros individuales.  
  
```dart  
// lib/domain/entities/product_filter_criteria.dart
import 'package:equatable/equatable.dart';

// Sentinel to distinguish between an unspecified value and an explicit null value.
class _Sentinel {
  const _Sentinel();
}
const _sentinel = _Sentinel();

class ProductFilterCriteria extends Equatable {
  final String? query;        // Search by name or description
  final bool? isAvailable;    // Filter by availability
  final double? minPrice;     // Minimum price range
  final double? maxPrice;     // Maximum price range
  final String? category;     // Filter by category

  const ProductFilterCriteria({
    this.query,
    this.isAvailable,
    this.minPrice,
    this.maxPrice,
    this.category,
  });

  // copyWith method using the _Sentinel pattern to handle explicit nulls.
  ProductFilterCriteria copyWith({
    Object? query = _sentinel,
    Object? isAvailable = _sentinel,
    Object? minPrice = _sentinel,
    Object? maxPrice = _sentinel,
    Object? category = _sentinel,
  }) {
    return ProductFilterCriteria(
      query: query == _sentinel ? this.query : query as String?,
      isAvailable: isAvailable == _sentinel ? this.isAvailable : isAvailable as bool?,
      minPrice: minPrice == _sentinel ? this.minPrice : minPrice as double?,
      maxPrice: maxPrice == _sentinel ? this.maxPrice : maxPrice as double?,
      category: category == _sentinel ? this.category : category as String?,
    );
  }

  @override
  List<Object?> get props => [
    query,
    isAvailable,
    minPrice,
    maxPrice,
    category,
  ];
}
```  
  
## 4. Definición de los Criterios de Ordenamiento (`ProductSortCriteria`)  
  
Esta clase define cómo se deben ordenar los productos. Incluye el campo por el cual ordenar y la dirección del ordenamiento (ascendente o descendente).  
  
```dart  
// lib/domain/entities/product_sort_criteria.dart
import 'package:equatable/equatable.dart';

/// Sorting fields available for Product
enum ProductSortBy {
  name,
  price,
  // Add other sortable fields here as needed
}

/// Sorting direction
enum SortDirection {
  asc,
  desc,
}

class ProductSortCriteria extends Equatable {
  final ProductSortBy sortBy;
  final SortDirection sortDirection;

  const ProductSortCriteria({
    required this.sortBy,
    this.sortDirection = SortDirection.asc, // Default: ascending order
  });

  /// Returns a copy with updated values
  ProductSortCriteria copyWith({
    ProductSortBy? sortBy,
    SortDirection? sortDirection,
  }) {
    return ProductSortCriteria(
      sortBy: sortBy ?? this.sortBy,
      sortDirection: sortDirection ?? this.sortDirection,
    );
  }

  @override
  List<Object?> get props => [sortBy, sortDirection];
}
```  
  
## 5. Capa de Datos (DataSource)  
  
La capa de datos es responsable de interactuar con la fuente de datos subyacente (en este caso, una base de datos `sqflite`). Aquí es donde la lógica de filtrado y ordenamiento se aplica directamente a la consulta.  
  
### Interfaz `ProductDataSource`  
  
Define el contrato para la fuente de datos de productos.  
  
```dart  
// lib/data/datasources/product_datasource.dart
import 'package:ucigenda_example/domain/entities/product.dart';
import 'package:ucigenda_example/domain/entities/product_filter_criteria.dart';
import 'package:ucigenda_example/domain/entities/product_sort_criteria.dart';

abstract class ProductDataSource {
  Future<List<Product>> getProducts({
    ProductFilterCriteria? criteria, 
    ProductSortCriteria? sortCriteria,
  });

  // Other CRUD methods can be declared here...
}
```  
  
### Implementación `ProductLocalDataSource`  
  
Esta implementación simula la interacción con una base de datos local (`sqflite`). La clave aquí es cómo se construye dinámicamente la cláusula `WHERE` de SQL basada en los `criteria` y la cláusula `ORDER BY` basada en `sortCriteria`.  
  
```dart  
// lib/data/datasources/product_local_datasource.dart
import 'package:ucigenda_example/core/services/db/database_repository.dart'; // Assumes a DatabaseRepository
import 'package:ucigenda_example/data/datasources/product_datasource.dart';
import 'package:ucigenda_example/domain/entities/product.dart';
import 'package:ucigenda_example/domain/entities/product_filter_criteria.dart';
import 'package:ucigenda_example/domain/entities/product_sort_criteria.dart';

class ProductLocalDataSource implements ProductDataSource {
  final DatabaseRepository _databaseRepository;

  ProductLocalDataSource(this._databaseRepository);

  @override
  Future<List<Product>> getProducts({
    ProductFilterCriteria? criteria,
    ProductSortCriteria? sortCriteria,
  }) async {
    final List<String> whereClauses = [];
    final List<dynamic> whereArgs = [];

    if (criteria?.query != null && criteria!.query!.isNotEmpty) {
      whereClauses.add('(name LIKE ? OR description LIKE ?)');
      whereArgs.add('%${criteria.query}%');
      whereArgs.add('%${criteria.query}%');
    }

    if (criteria?.isAvailable != null) {
      whereClauses.add('isAvailable = ?');
      whereArgs.add(criteria!.isAvailable! ? 1 : 0);
    }

    if (criteria?.minPrice != null) {
      whereClauses.add('price >= ?');
      whereArgs.add(criteria!.minPrice);
    }

    if (criteria?.maxPrice != null) {
      whereClauses.add('price <= ?');
      whereArgs.add(criteria!.maxPrice);
    }

    if (criteria?.category != null && criteria!.category!.isNotEmpty) {
      whereClauses.add('category = ?');
      whereArgs.add(criteria!.category);
    }

    String? orderBy;
    if (sortCriteria != null) {
      String column;
      switch (sortCriteria.sortBy) {
        case ProductSortBy.name:
          column = 'name';
          break;
        case ProductSortBy.price:
          column = 'price';
          break;
        // Add other sortable fields here as needed
      }
      orderBy = '$column ${sortCriteria.sortDirection == SortDirection.asc ? 'ASC' : 'DESC'}';
    }

    final maps = await _databaseRepository.query(
      'Products',
      where: whereClauses.isNotEmpty ? whereClauses.join(' AND ') : null,
      whereArgs: whereArgs.isNotEmpty ? whereArgs : null,
      orderBy: orderBy,
    );

    return maps.map((map) => Product.fromMap(map)).toList();
  }

  // Other CRUD methods implementation...
}
```  
  
## 6. Capa de Repositorio  
  
La capa de repositorio actúa como una abstracción sobre la fuente de datos, proporcionando una interfaz limpia para la lógica de negocio.  
  
### Interfaz `ProductRepository`  
  
```dart  
// lib/domain/repositories/product_repository.dart
import 'package:ucigenda_example/domain/entities/product.dart';
import 'package:ucigenda_example/domain/entities/product_filter_criteria.dart';
import 'package:ucigenda_example/domain/entities/product_sort_criteria.dart';

abstract class ProductRepository {
  Future<List<Product>> getProducts({
    ProductFilterCriteria? criteria,
    ProductSortCriteria? sortCriteria,
  });

  // Other CRUD methods...
}
```  
  
### Implementación `ProductRepositoryImpl`  
  
```dart  
// lib/data/repositories/product_repository_impl.dart
import 'package:ucigenda_example/data/datasources/product_datasource.dart';
import 'package:ucigenda_example/domain/entities/product.dart';
import 'package:ucigenda_example/domain/entities/product_filter_criteria.dart';
import 'package:ucigenda_example/domain/entities/product_sort_criteria.dart';
import 'package:ucigenda_example/domain/repositories/product_repository.dart';

class ProductRepositoryImpl implements ProductRepository {
  final ProductDataSource _dataSource;

  ProductRepositoryImpl(this._dataSource);

  @override
  Future<List<Product>> getProducts({
    ProductFilterCriteria? criteria,
    ProductSortCriteria? sortCriteria,
  }) {
    return _dataSource.getProducts(
      criteria: criteria, 
      sortCriteria: sortCriteria,
    );
  }

  // Implementation of other CRUD methods...
}
```  
  
## 7. Capa de Casos de Uso (UseCase)  
  
Los casos de uso orquestan la lógica de negocio y son el punto de entrada para las operaciones desde la capa de presentación.  
  
### `GetProducts` Use Case  
  
```dart  
// lib/domain/usecases/get_products.dart
import 'package:ucigenda_example/domain/entities/product.dart';
import 'package:ucigenda_example/domain/entities/product_filter_criteria.dart';
import 'package:ucigenda_example/domain/entities/product_sort_criteria.dart';
import 'package:ucigenda_example/domain/repositories/product_repository.dart';

class GetProducts {
  final ProductRepository repository;

  GetProducts(this.repository);

  Future<List<Product>> call({
    ProductFilterCriteria? criteria,
    ProductSortCriteria? sortCriteria,
  }) {
    return repository.getProducts(
      criteria: criteria,
      sortCriteria: sortCriteria,
    );
  }
}
```  
  
## 8. Capa de Gestión de Estado (Cubit)  
  
El `Cubit` gestionará el estado de la lista de productos, incluyendo los criterios de filtro y ordenamiento actuales, y los diferentes estados de carga, error y éxito.  
  
### Estados (`ProductListState`)  
  
```dart  
// lib/presentation/blocs/product_list/product_list_state.dart
import 'package:equatable/equatable.dart';
import 'package:ucigenda_example/domain/entities/product.dart';

abstract class ProductListState extends Equatable {
  const ProductListState();

  @override
  List<Object> get props => [];
}

class ProductListInitial extends ProductListState {}

class ProductListLoading extends ProductListState {}

class ProductListLoaded extends ProductListState {
  final List<Product> products;

  const ProductListLoaded(this.products);

  @override
  List<Object> get props => [products];
}

class ProductListError extends ProductListState {
  final String message;

  const ProductListError(this.message);

  @override
  List<Object> get props => [message];
}
```  
  
### `ProductListCubit`  
  
Este `Cubit` contendrá la lógica para cargar productos, aplicar filtros y ordenamiento. Es crucial que mantenga instancias de `ProductFilterCriteria` y `ProductSortCriteria` para aplicar los criterios correctamente.  
  
```dart  
// lib/presentation/blocs/product_list/product_list_cubit.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ucigenda_example/domain/entities/product_filter_criteria.dart';
import 'package:ucigenda_example/domain/entities/product_sort_criteria.dart';
import 'package:ucigenda_example/domain/usecases/get_products.dart';
import 'package:ucigenda_example/presentation/blocs/product_list/product_list_state.dart';

class ProductListCubit extends Cubit<ProductListState> {
  final GetProducts _getProductsUseCase;
  
  ProductFilterCriteria _currentCriteria = const ProductFilterCriteria();
  ProductSortCriteria _currentSortCriteria = const ProductSortCriteria(
    sortBy: ProductSortBy.name,
    sortDirection: SortDirection.asc,
  );

  ProductListCubit({required GetProducts getProductsUseCase})
      : _getProductsUseCase = getProductsUseCase,
        super(ProductListInitial());

  /// Loads the list of products applying the current filter and sort criteria.
  Future<void> fetchProducts({
    ProductFilterCriteria? criteria,
    ProductSortCriteria? sortCriteria,
  }) async {
    emit(ProductListLoading());
    try {
      // Update current criteria if new ones provided.
      _currentCriteria = criteria ?? _currentCriteria;
      _currentSortCriteria = sortCriteria ?? _currentSortCriteria;

      final products = await _getProductsUseCase(
        criteria: _currentCriteria,
        sortCriteria: _currentSortCriteria,
      );

      emit(ProductListLoaded(products));
    } catch (e) {
      emit(ProductListError('Failed to load products: ${e.toString()}'));
    }
  }

  /// Sets the search query text and reloads products.
  void setQuery(String? query) {
    _currentCriteria = _currentCriteria.copyWith(query: query);
    fetchProducts();
  }

  /// Sets the availability filter and reloads products.
  void setIsAvailableFilter(bool? isAvailable) {
    _currentCriteria = _currentCriteria.copyWith(isAvailable: isAvailable);
    fetchProducts();
  }

  /// Sets the price range and reloads products.
  void setPriceRange(double? minPrice, double? maxPrice) {
    _currentCriteria = _currentCriteria.copyWith(minPrice: minPrice, maxPrice: maxPrice);
    fetchProducts();
  }

  /// Sets the category filter and reloads products.
  void setCategory(String? category) {
    _currentCriteria = _currentCriteria.copyWith(category: category);
    fetchProducts();
  }

  /// Sets the sorting criteria and reloads products.
  void setSortCriteria(ProductSortCriteria sortCriteria) {
    _currentSortCriteria = sortCriteria;
    fetchProducts();
  }

  /// Clears all filters and reloads products.
  void clearFilters() {
    _currentCriteria = const ProductFilterCriteria();
    _currentSortCriteria = const ProductSortCriteria(
      sortBy: ProductSortBy.name,
      sortDirection: SortDirection.asc,
    );
    fetchProducts();
  }

  /// Clears all filters except search query and reloads products.
  void clearNonQueryFilters() {
    _currentCriteria = _currentCriteria.copyWith(
      isAvailable: null,
      minPrice: null,
      maxPrice: null,
      category: null,
    );
    _currentSortCriteria = const ProductSortCriteria(
      sortBy: ProductSortBy.name,
      sortDirection: SortDirection.asc,
    );
    fetchProducts();
  }
}
```  
  
## 9. Capa de Interfaz de Usuario (UI)  
  
La UI es donde el usuario interactúa con los filtros y el ordenamiento. Utilizaremos un `StatefulWidget` para manejar el `TextEditingController` de la búsqueda y `PopupMenuButton`s para los filtros y el ordenamiento. Se incluye la lógica de debounce para el campo de búsqueda.  
  
```dart  
// lib/presentation/pages/product_list_page.dart
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ucigenda_example/presentation/blocs/product_list/product_list_cubit.dart';
import 'package:ucigenda_example/presentation/blocs/product_list/product_list_state.dart';
import 'package:ucigenda_example/domain/entities/product_sort_criteria.dart';

// Enum for availability filter options
enum AvailabilityFilterOption { all, available, unavailable }

class ProductListPage extends StatefulWidget {
  const ProductListPage({super.key});

  @override
  State<ProductListPage> createState() => _ProductListPageState();
}

class _ProductListPageState extends State<ProductListPage> {
  late TextEditingController _searchController;
  Timer? _debounce; // Debounce timer

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
    // Fetch products on page initialization
    context.read<ProductListCubit>().fetchProducts();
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
        title: const Text('Products'), // AppBar title
        actions: [
          // SearchBar placed directly in actions without Expanded
          SearchBar(
            constraints: const BoxConstraints(
              maxWidth: 360,
              minWidth: 120,
              maxHeight: 44,
              minHeight: 40,
            ),
            controller: _searchController,
            elevation: const MaterialStatePropertyAll(0),
            padding: const MaterialStatePropertyAll(
              EdgeInsets.symmetric(horizontal: 16.0),
            ),
            leading: const Icon(Icons.search),
            hintText: 'Search products...', // Search bar hint text
            onChanged: (query) {
              if (_debounce?.isActive ?? false) _debounce?.cancel();
              _debounce = Timer(const Duration(milliseconds: 500), () {
                context.read<ProductListCubit>().setQuery(query);
              });
            },
          ),
          const SizedBox(width: 8.0), // Space between SearchBar and buttons

          // Availability filter button
          PopupMenuButton<AvailabilityFilterOption>(
            onSelected: (selectedOption) {
              if (selectedOption == AvailabilityFilterOption.all) {
                // Clear all filters except the search query
                context.read<ProductListCubit>().clearNonQueryFilters();
              } else {
                bool? isAvailableValue;
                if (selectedOption == AvailabilityFilterOption.available) {
                  isAvailableValue = true;
                } else if (selectedOption == AvailabilityFilterOption.unavailable) {
                  isAvailableValue = false;
                }
                context.read<ProductListCubit>().setIsAvailableFilter(isAvailableValue);
              }
            },
            itemBuilder: (context) => <PopupMenuEntry<AvailabilityFilterOption>>[
              const PopupMenuItem(
                value: AvailabilityFilterOption.all,
                child: Text('All'),
              ),
              const PopupMenuItem(
                value: AvailabilityFilterOption.available,
                child: Text('Available'),
              ),
              const PopupMenuItem(
                value: AvailabilityFilterOption.unavailable,
                child: Text('Unavailable'),
              ),
            ],
            icon: const Icon(Icons.filter_list),
          ),

          // Sorting button
          PopupMenuButton<ProductSortCriteria>(
            onSelected: (sortCriteria) {
              context.read<ProductListCubit>().setSortCriteria(sortCriteria);
            },
            itemBuilder: (context) => <PopupMenuEntry<ProductSortCriteria>>[
              const PopupMenuItem(
                value: ProductSortCriteria(
                  sortBy: ProductSortBy.name,
                  sortDirection: SortDirection.asc,
                ),
                child: Text('Name (A-Z)'),
              ),
              const PopupMenuItem(
                value: ProductSortCriteria(
                  sortBy: ProductSortBy.name,
                  sortDirection: SortDirection.desc,
                ),
                child: Text('Name (Z-A)'),
              ),
              const PopupMenuItem(
                value: ProductSortCriteria(
                  sortBy: ProductSortBy.price,
                  sortDirection: SortDirection.asc,
                ),
                child: Text('Price (Low to High)'),
              ),
              const PopupMenuItem(
                value: ProductSortCriteria(
                  sortBy: ProductSortBy.price,
                  sortDirection: SortDirection.desc,
                ),
                child: Text('Price (High to Low)'),
              ),
            ],
            icon: const Icon(Icons.sort),
          ),

          // Clear all filter button
          IconButton(
            icon: const Icon(Icons.clear),
            onPressed: () {
              _searchController.clear();
              context.read<ProductListCubit>().clearFilters();
            },
          ),
        ],
      ),
      body: BlocBuilder<ProductListCubit, ProductListState>(
        builder: (context, state) {
          if (state is ProductListInitial) {
            return const Center(child: Text('Start searching or apply filters.'));
          } else if (state is ProductListLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is ProductListError) {
            return Center(child: Text(state.message));
          } else if (state is ProductListLoaded) {
            if (state.products.isEmpty) {
              return const Center(child: Text('No products found.'));
            }
            return ListView.builder(
              itemCount: state.products.length,
              itemBuilder: (context, index) {
                final product = state.products[index];
                return Card(
                  margin: const EdgeInsets.all(8.0),
                  child: ListTile(
                    title: Text(product.name),
                    subtitle: Text('Category: ${product.category} - Price: \$${product.price.toStringAsFixed(2)}'),
                    trailing: Text(product.isAvailable ? 'Available' : 'Unavailable'),
                  ),
                );
              },
            );
          }
          return const Center(child: Text('Unrecognized state'));
        },
      ),
    );
  }
}

```  
  
## 10. Registro de Dependencias (GetIt)  
  
Para que el sistema funcione, es necesario registrar las dependencias en un contenedor de inyección de dependencias como `GetIt`. Esto asegura que las instancias correctas de repositorios, fuentes de datos y casos de uso se proporcionen al `Cubit`.  
  
```dart  
// lib/core/di/service_locator.dart (example)
import 'package:get_it/get_it.dart';
import 'package:ucigenda_example/data/datasources/product_datasource.dart';
import 'package:ucigenda_example/data/datasources/product_local_datasource.dart';
import 'package:ucigenda_example/data/repositories/product_repository_impl.dart';
import 'package:ucigenda_example/domain/repositories/product_repository.dart';
import 'package:ucigenda_example/domain/usecases/get_products.dart';
import 'package:ucigenda_example/presentation/blocs/product_list/product_list_cubit.dart';
import 'package:ucigenda_example/core/services/db/database_repository.dart'; // Assumes already registered
import 'package:ucigenda_example/core/services/db/sqflite_database_repository.dart'; // Assumes already registered

final GetIt sl = GetIt.instance;

void setupLocator() {
  // Core services (example, assuming they already exist)
  sl.registerLazySingleton<DatabaseRepository>(() => SqfliteDatabaseRepository());

  // Data sources
  sl.registerLazySingleton<ProductDataSource>(() => ProductLocalDataSource(sl()));

  // Repositories
  sl.registerLazySingleton<ProductRepository>(() => ProductRepositoryImpl(sl()));

  // Use cases
  sl.registerLazySingleton<GetProducts>(() => GetProducts(sl()));

  // Cubits
  sl.registerFactory<ProductListCubit>(() => ProductListCubit(getProductsUseCase: sl()));
}
```  
  
## 11. Conclusión  
  
Este enfoque proporciona un sistema de filtrado y ordenamiento robusto y escalable para aplicaciones Flutter. Al separar claramente las responsabilidades en capas (entidades, criterios, datos, repositorio, casos de uso, Cubit y UI), se logra un código más mantenible, testeable y fácil de entender. El uso de `ProductFilterCriteria` y `ProductSortCriteria`, junto con el patrón `_Sentinel` en `copyWith`, permite una gestión flexible de los criterios. Este patrón es adaptable a cualquier entidad y conjunto de filtros/ordenamientos que su aplicación pueda requerir.  
  
---  
### 🔗 -> Related Word  
- Link all related words