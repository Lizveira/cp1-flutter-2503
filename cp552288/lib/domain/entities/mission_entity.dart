// Entidade que representa uma missão

class MissionEntity {
  final int id;
  final String name;
  final String launch_date;
  final String status;

  // Construtor da entidade
  MissionEntity({
    required this.id,
    required this.name,
    required this.launch_date,
    required this.status,
  });
}
