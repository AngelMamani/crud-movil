class Persona {
  final int? id;
  final String nombre;
  final String email;
  final DateTime createdAt;

  Persona({
    this.id,
    required this.nombre,
    required this.email,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory Persona.fromJson(Map<String, dynamic> json) {
    return Persona(
      id: json['id'] as int?,
      nombre: json['nombre'] as String,
      email: json['email'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nombre': nombre,
      'email': email,
      'created_at': createdAt.toIso8601String(),
    };
  }

  // Método para crear JSON sin ID (útil para operaciones de inserción)
  Map<String, dynamic> toJsonWithoutId() {
    return {
      'nombre': nombre,
      'email': email,
      // NO enviamos id ni created_at - Supabase los maneja automáticamente
    };
  }

  Persona copyWith({
    int? id,
    String? nombre,
    String? email,
    DateTime? createdAt,
  }) {
    return Persona(
      id: id ?? this.id,
      nombre: nombre ?? this.nombre,
      email: email ?? this.email,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Persona &&
        other.id == id &&
        other.nombre == nombre &&
        other.email == email;
  }

  @override
  int get hashCode => id.hashCode ^ nombre.hashCode ^ email.hashCode;

  @override
  String toString() {
    return 'Persona(id: $id, nombre: $nombre, email: $email, createdAt: $createdAt)';
  }
}
