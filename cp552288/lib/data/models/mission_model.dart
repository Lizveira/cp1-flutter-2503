
// Model que representa uma missão e faz conversão do Json
// tem que ter id, nome, data de lancamento, status(planejada, em andamento, concluida)
import 'package:cp552288/domain/entities/mission_entity.dart';

class MissionModel {
 final int id;
 final String name;
 final String launch_date;
final String status; 

MissionModel({required this.id, required this.name, required this.launch_date, required this.status});

// Cria um MissionModel a partir de um mapa Json 

factory MissionModel.fromJson(Map<String, dynamic> json){
  return MissionModel(id: json["id"], 
  name: json["name"],
  launch_date: json["launch_date"], 
  status: json["status"]
  );

}

factory MissionModel.fromEntity(MissionModel entity){
  return MissionModel(
    id: entity.id, 
    name: entity.name, 
    launch_date: entity.launch_date, 
    status: entity.status
    );
}


// Converte o MissionModel em um mapa JSON
Map<String, dynamic> toJson(){
  return {'id' : id ,'name' : name, 'launch_date' : launch_date, 'status' : status};
}

// Converte MissionModel para MissionEntity
MissionEntity toEntity(){
  return MissionEntity(id: id, name: name, launch_date: launch_date, status: status);
}


}