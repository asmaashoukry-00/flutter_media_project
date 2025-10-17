class PaginationInfo {
  final int total;
  final int skip;
  final int limit;

  PaginationInfo({
    required this.total,
    required this.skip,
    required this.limit,
  });

  factory PaginationInfo.fromJson(Map<String, dynamic> json) {
    return PaginationInfo(
      total: json['total'] is int ? json['total'] as int : int.tryParse(json['total'].toString()) ?? 0,
      skip: json['skip'] is int ? json['skip'] as int : int.tryParse(json['skip'].toString()) ?? 0,
      limit: json['limit'] is int ? json['limit'] as int : int.tryParse(json['limit'].toString()) ?? 30,
    );
  }

  bool get hasNextPage => skip + limit < total;
  bool get hasPreviousPage => skip > 0;

  int get currentPage => (skip / limit).floor() + 1;
  int get totalPages => (total / limit).ceil();
}