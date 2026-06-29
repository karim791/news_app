class SearchBody {
  final String q;
  final String searchIn;
  final int? pageSize;
  final int? page;

  const SearchBody({
    required this.q,
     this.pageSize,
     this.page,
     this.searchIn='title',
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'q': q, 'pageSize': pageSize,'searchIn':searchIn, 'page': page};
  }

  factory SearchBody.fromMap(Map<String, dynamic> map) {
    return SearchBody(
      q: map['q'] as String,
      pageSize: map['pageSize'] != null ? map['pageSize'] as int : null,
      page: map['page'] != null ? map['page'] as int : null,
    );
  }
}
