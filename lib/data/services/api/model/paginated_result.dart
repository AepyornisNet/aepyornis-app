class PaginatedResult<T> {
  const PaginatedResult({
    required this.items,
    required this.page,
    required this.perPage,
    required this.totalPages,
    required this.totalCount,
  });

  final List<T> items;
  final int page;
  final int perPage;
  final int totalPages;
  final int totalCount;

  bool get hasMore => page < totalPages;
}
