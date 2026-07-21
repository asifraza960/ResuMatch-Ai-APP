class OptimizedBullet {
  final String role;
  final String original;
  final String optimized;
  final String highlightedPhrase;

  const OptimizedBullet({
    required this.role,
    required this.original,
    required this.optimized,
    required this.highlightedPhrase,
  });

  factory OptimizedBullet.fromJson(Map<String, dynamic> json) {
    return OptimizedBullet(
      role: json['role'] as String,
      original: json['original'] as String,
      optimized: json['optimized'] as String,
      highlightedPhrase: json['highlightedPhrase'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'role': role,
      'original': original,
      'optimized': optimized,
      'highlightedPhrase': highlightedPhrase,
    };
  }

  OptimizedBullet copyWith({
    String? role,
    String? original,
    String? optimized,
    String? highlightedPhrase,
  }) {
    return OptimizedBullet(
      role: role ?? this.role,
      original: original ?? this.original,
      optimized: optimized ?? this.optimized,
      highlightedPhrase: highlightedPhrase ?? this.highlightedPhrase,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is OptimizedBullet &&
        other.role == role &&
        other.original == original &&
        other.optimized == optimized &&
        other.highlightedPhrase == highlightedPhrase;
  }

  @override
  int get hashCode {
    return Object.hash(
      role,
      original,
      optimized,
      highlightedPhrase,
    );
  }
}
