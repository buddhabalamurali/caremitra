import 'package:equatable/equatable.dart';
import 'models/care_service.dart';

class HomeState extends Equatable {
  final bool isLoading;
  final List<CareService> services;
  final String searchQuery;
  final int selectedTab;
  final String? error;

  const HomeState({
    this.isLoading = false,
    this.services = const [],
    this.searchQuery = '',
    this.selectedTab = 0,
    this.error,
  });

  List<CareService> get filteredServices {
    final query = searchQuery.trim().toLowerCase();

    if (query.isEmpty) {
      return services;
    }

    return services.where((service) {
      return service.title.toLowerCase().contains(query) ||
          service.subtitle.toLowerCase().contains(query);
    }).toList();
  }

  HomeState copyWith({
    bool? isLoading,
    List<CareService>? services,
    String? searchQuery,
    int? selectedTab,
    String? error,
    bool clearError = false,
  }) {
    return HomeState(
      isLoading: isLoading ?? this.isLoading,
      services: services ?? this.services,
      searchQuery: searchQuery ?? this.searchQuery,
      selectedTab: selectedTab ?? this.selectedTab,
      error: clearError ? null : error ?? this.error,
    );
  }

  @override
  List<Object?> get props => [
    isLoading,
    services,
    searchQuery,
    selectedTab,
    error,
  ];
}