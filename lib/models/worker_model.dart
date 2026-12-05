class Worker {
  final String id;
  final String name;
  final double monthlySalary;

  const Worker({
    required this.id,
    required this.name,
    required this.monthlySalary,
  });

  Worker copyWith({String? id, String? name, double? monthlySalary}) {
    return Worker(
      id: id ?? this.id,
      name: name ?? this.name,
      monthlySalary: monthlySalary ?? this.monthlySalary,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'monthlySalary': monthlySalary,
  };

  factory Worker.fromJson(Map<String, dynamic> json) => Worker(
    id: json['id'] as String,
    name: json['name'] as String,
    monthlySalary: (json['monthlySalary'] as num).toDouble(),
  );
}
