// Classe responsavel pelas requisições http que usa o DIO

import 'package:dio/dio.dart';

class CustomHttpClient {
  //Metodo para deletar uma missão pelo id
  Future<void> deleteMission(int id) async {
    await dio.delete('https://gdapp.com.br/api/fiap/missions/$id');
  }

  final Dio dio;

  //Inicializa o client Dio
  CustomHttpClient() : dio = Dio();

// Get para buscar novas missões
  Future<Response> getMissions() async{
    return await dio.get('https://gdapp.com.br/api/fiap/missions');
  }

// Método para cadastrar novas missões
Future<void> createMission(Map<String, dynamic> data) async{
  await dio.post('https://gdapp.com.br/api/fiap/missions', data: data);
}
}
