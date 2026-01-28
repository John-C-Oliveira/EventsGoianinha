import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/user.dart';
import '../models/event.dart';
import 'storage_service.dart';

class ApiService {
  static const String baseUrl = 'http://10.0.2.2:3000'; // Android emulator

  static Future<Map<String, dynamic>> register({
    required String nome,
    required String email,
    required String senha,
    required String tipo,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/auth/register'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'nome': nome,
          'email': email,
          'senha': senha,
          'tipo': tipo,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        await StorageService.saveToken(data['token']);
        await StorageService.saveUser(jsonEncode(data['usuario']));
        return {'success': true, 'usuario': User.fromJson(data['usuario'])};
      } else {
        final error = jsonDecode(response.body);
        return {'success': false, 'error': error['erro'] ?? 'Erro ao registrar'};
      }
    } catch (e) {
      return {'success': false, 'error': 'Erro de conexão: $e'};
    }
  }

  static Future<Map<String, dynamic>> login({
    required String email,
    required String senha,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/auth/login'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'email': email,
          'senha': senha,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        await StorageService.saveToken(data['token']);
        await StorageService.saveUser(jsonEncode(data['usuario']));
        return {'success': true, 'usuario': User.fromJson(data['usuario'])};
      } else {
        final error = jsonDecode(response.body);
        return {'success': false, 'error': error['erro'] ?? 'Erro ao fazer login'};
      }
    } catch (e) {
      return {'success': false, 'error': 'Erro de conexão: $e'};
    }
  }

  static Future<Map<String, dynamic>> getEvents({
    String? categoria,
    String? busca,
    bool somenteFavoritos = false,
  }) async {
    try {
      String url = '$baseUrl/events';
      final params = <String, String>{};
      
      if (categoria != null) params['categoria'] = categoria;
      if (busca != null) params['busca'] = busca;
      if (somenteFavoritos) params['somenteFavoritos'] = 'true';

      final uri = Uri.parse(url).replace(queryParameters: params.isEmpty ? null : params);
      final token = await StorageService.getToken();

      final response = await http.get(
        uri,
        headers: {
          'Content-Type': 'application/json',
          if (token != null) 'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        return {
          'success': true,
          'events': data.map((e) => Event.fromJson(e)).toList(),
        };
      } else {
        return {'success': false, 'error': 'Erro ao buscar eventos'};
      }
    } catch (e) {
      return {'success': false, 'error': 'Erro de conexão: $e'};
    }
  }

  static Future<Map<String, dynamic>> getEventById(int id) async {
    try {
      final token = await StorageService.getToken();
      final response = await http.get(
        Uri.parse('$baseUrl/events/$id'),
        headers: {
          'Content-Type': 'application/json',
          if (token != null) 'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        return {
          'success': true,
          'event': Event.fromJson(jsonDecode(response.body)),
        };
      } else {
        return {'success': false, 'error': 'Evento não encontrado'};
      }
    } catch (e) {
      return {'success': false, 'error': 'Erro de conexão: $e'};
    }
  }

  static Future<Map<String, dynamic>> createEvent(Event event) async {
    try {
      final token = await StorageService.getToken();
      if (token == null) {
        return {'success': false, 'error': 'Usuário não autenticado'};
      }

      final response = await http.post(
        Uri.parse('$baseUrl/events'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode(event.toJson()),
      );

      if (response.statusCode == 201) {
        return {'success': true};
      } else {
        final error = jsonDecode(response.body);
        return {'success': false, 'error': error['erro'] ?? 'Erro ao criar evento'};
      }
    } catch (e) {
      return {'success': false, 'error': 'Erro de conexão: $e'};
    }
  }

  static Future<Map<String, dynamic>> updateEvent(int id, Event event) async {
    try {
      final token = await StorageService.getToken();
      if (token == null) {
        return {'success': false, 'error': 'Usuário não autenticado'};
      }

      final response = await http.put(
        Uri.parse('$baseUrl/events/$id'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode(event.toJson()),
      );

      if (response.statusCode == 200) {
        return {'success': true};
      } else {
        final error = jsonDecode(response.body);
        return {'success': false, 'error': error['erro'] ?? 'Erro ao atualizar evento'};
      }
    } catch (e) {
      return {'success': false, 'error': 'Erro de conexão: $e'};
    }
  }

  static Future<Map<String, dynamic>> deleteEvent(int id) async {
    try {
      final token = await StorageService.getToken();
      if (token == null) {
        return {'success': false, 'error': 'Usuário não autenticado'};
      }

      final response = await http.delete(
        Uri.parse('$baseUrl/events/$id'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        return {'success': true};
      } else {
        final error = jsonDecode(response.body);
        return {'success': false, 'error': error['erro'] ?? 'Erro ao deletar evento'};
      }
    } catch (e) {
      return {'success': false, 'error': 'Erro de conexão: $e'};
    }
  }

  static Future<Map<String, dynamic>> getMyEvents() async {
    try {
      final token = await StorageService.getToken();
      if (token == null) {
        return {'success': false, 'error': 'Usuário não autenticado'};
      }

      final response = await http.get(
        Uri.parse('$baseUrl/events/user/my-events'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        return {
          'success': true,
          'events': data.map((e) => Event.fromJson(e)).toList(),
        };
      } else {
        return {'success': false, 'error': 'Erro ao buscar eventos'};
      }
    } catch (e) {
      return {'success': false, 'error': 'Erro de conexão: $e'};
    }
  }

  static Future<Map<String, dynamic>> addFavorite(int eventoId) async {
    try {
      final token = await StorageService.getToken();
      if (token == null) {
        return {'success': false, 'error': 'Usuário não autenticado'};
      }

      final response = await http.post(
        Uri.parse('$baseUrl/favorites'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({'eventoId': eventoId}),
      );

      if (response.statusCode == 201) {
        return {'success': true};
      } else {
        final error = jsonDecode(response.body);
        return {'success': false, 'error': error['erro'] ?? 'Erro ao favoritar'};
      }
    } catch (e) {
      return {'success': false, 'error': 'Erro de conexão: $e'};
    }
  }

  static Future<Map<String, dynamic>> removeFavorite(int eventoId) async {
    try {
      final token = await StorageService.getToken();
      if (token == null) {
        return {'success': false, 'error': 'Usuário não autenticado'};
      }

      final response = await http.delete(
        Uri.parse('$baseUrl/favorites/$eventoId'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        return {'success': true};
      } else {
        final error = jsonDecode(response.body);
        return {'success': false, 'error': error['erro'] ?? 'Erro ao desfavoritar'};
      }
    } catch (e) {
      return {'success': false, 'error': 'Erro de conexão: $e'};
    }
  }

  static Future<Map<String, dynamic>> getFavorites() async {
    try {
      final token = await StorageService.getToken();
      if (token == null) {
        return {'success': false, 'error': 'Usuário não autenticado'};
      }

      final response = await http.get(
        Uri.parse('$baseUrl/favorites'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        return {
          'success': true,
          'events': data.map((e) => Event.fromJson(e)).toList(),
        };
      } else {
        return {'success': false, 'error': 'Erro ao buscar favoritos'};
      }
    } catch (e) {
      return {'success': false, 'error': 'Erro de conexão: $e'};
    }
  }
}
