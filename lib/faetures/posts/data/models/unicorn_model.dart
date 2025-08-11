class Unicorn {
  final String? id; 
  final String name;
  final String color;

  Unicorn({
    this.id,
    required this.name,
    required this.color,
  });

  factory Unicorn.fromJson(Map<String, dynamic> json) {
    return Unicorn(
      id: json['_id'] as String?,
      name: json['name'] as String,
      color: json['color'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'color': color,
    };
  }

  @override
  String toString() {
    return 'Unicorn(id: $id, name: $name, color: $color)';
  }
}