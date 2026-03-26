import 'package:flutter/material.dart';
import 'package:dio/dio.dart';

class NasaHomeScreen extends StatefulWidget {
  const NasaHomeScreen({super.key});

  @override
  State<NasaHomeScreen> createState() => _NasaHomeScreenState();
}

class _NasaHomeScreenState extends State<NasaHomeScreen> {
  final Dio _dio = Dio();

  List<Map<String, dynamic>> _missions = [];
  bool _isLoading = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _fetchMissions();
  }

  // Consome a API de missões e atualiza o estado da tela
  Future<void> _fetchMissions() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      // Faz a requisição GET para a API de missões da NASA
      final response = await _dio.get('https://gdapp.com.br/api/fiap/missions');
      final List data = response.data;
      setState(() {
        _missions = data.cast<Map<String, dynamic>>();
      });
    } on DioException catch (e) {
      setState(() {
        _errorMessage = 'Erro ao carregar missões: ${e.message}';
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('NASA - Missões'),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _fetchMissions,
          ),
        ],
      ),
      // Exibe loading, erro ou a lista conforme o estado atual
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _errorMessage != null
          //Exibe a mensagem de erro caso a requisição falhe
          ? Center(child: Text(_errorMessage!))
          //Exibe a lista de missões quando os dados estão disponíveis
          : ListView.builder(
              itemCount: _missions.length,
              itemBuilder: (context, index) {
                final mission = _missions[index];

                return ListTile(
                  leading: CircleAvatar(child: Text('${mission['id']}')),
                  title: Text(mission['name']),
                  subtitle: Text('Lançamento: ${mission['launch_date']}'),
                  trailing: Text(mission['status']),
                );
              },
            ),
    );
  }
}
