class Event {
  final int id;
  final String titulo;
  final String descricao;
  final DateTime dataHora;
  final String local;
  final String categoria;
  final bool destaque;
  final int criadoPor;
  final String estabelecimento;
  bool isFavorite;

  Event({
    required this.id,
    required this.titulo,
    required this.descricao,
    required this.dataHora,
    required this.local,
    required this.categoria,
    required this.destaque,
    required this.criadoPor,
    required this.estabelecimento,
    this.isFavorite = false,
  });

  factory Event.fromJson(Map<String, dynamic> json) {
    return Event(
      id: json['id'],
      titulo: json['titulo'],
      descricao: json['descricao'] ?? '',
      dataHora: DateTime.parse(json['dataHora']),
      local: json['local'],
      categoria: json['categoria'],
      destaque: json['destaque'] == 1 || json['destaque'] == true,
      criadoPor: json['criadoPor'],
      estabelecimento: json['estabelecimento'] ?? 'Desconhecido',
      isFavorite: json['isFavorite'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'titulo': titulo,
      'descricao': descricao,
      'dataHora': dataHora.toIso8601String(),
      'local': local,
      'categoria': categoria,
      'destaque': destaque,
    };
  }
}
