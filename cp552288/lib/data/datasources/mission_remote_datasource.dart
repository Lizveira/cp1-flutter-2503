
// Classe responsavel por acessar os dados de missions pela API
import 'package:cp552288/data/models/mission_model.dart';
import 'package:cp552288/domain/entities/mission_entity.dart';

import '../../core/http_client.dart';
import 'dart:io';

class MissionRemoteDatasource {

  Future<bool> deleteMission(int id) async{
  try {
      await httpClient.deleteMission(id);
      return true;
    } catch (e) {
      // Log ou tratamento específico
      return false;
    }
  }

  final CustomHttpClient httpClient;

  MissionRemoteDatasource(this.httpClient);

  Future<List<MissionEntity>> getMissions() async {

    final response = await httpClient.getMissions();
    final List<dynamic> dataList = response.data is List ? response.data : [];

    return dataList
    .map((e) => MissionModel.fromJson(e))
    .map((model) => model.toEntity())
    .toList();

  }

  Future<bool> createMission(MissionEntity mission) async {
     try {
      final model = MissionModel.fromEntity(mission);
      await httpClient.createMission(model.toJson());
      return true;
    } catch (e) {
      // Aqui você pode logar o erro ou tratar de forma específica
      return false;
    }
  }


}