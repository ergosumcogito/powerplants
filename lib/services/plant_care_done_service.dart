import 'package:frontend/services/api_client.dart';
import '../models/plant_care_done.dart';

class PlantCareDoneService {
  final ApiClient _client;

  PlantCareDoneService(this._client);

  Future<List<PlantCareDone>> getAllDones(String ruleId) async {
    try {
      final response = await _client.get('/rules/$ruleId/dones');

      if (response.statusCode != 200) {
        throw Exception('Failed to fetch dones for rule $ruleId: ${response.statusCode}');
      }

      final List<dynamic> data = response.data as List<dynamic>;
      return data.map((json) => PlantCareDone.fromJson(json as Map<String, dynamic>)).toList();
    } catch (e) {
      throw Exception('Error fetching dones for rule $ruleId: $e');
    }
  }

  Future<PlantCareDone> getDoneById(String ruleId, String doneId) async {
    try {
      final response = await _client.get('/rules/$ruleId/dones/$doneId');

      if (response.statusCode != 200) {
        throw Exception('Failed to fetch done $doneId: ${response.statusCode}');
      }

      return PlantCareDone.fromJson(response.data as Map<String, dynamic>);
    } catch (e) {
      throw Exception('Error fetching done $doneId: $e');
    }
  }

  Future<PlantCareDone> createDone(
      String ruleId, String accountId, PlantCareDone done) async {
    try {
      final response = await _client.post(
        '/rules/$ruleId/dones/$accountId',
        data: done.toJson(),
      );

      if (response.statusCode != 201) {
        throw Exception('Failed to create done: ${response.statusCode}');
      }

      return PlantCareDone.fromJson(response.data as Map<String, dynamic>);
    } catch (e) {
      throw Exception('Error creating done for rule $ruleId: $e');
    }
  }

  Future<PlantCareDone> updateDoneById(
      String ruleId, String doneId, PlantCareDone done) async {
    try {
      final response = await _client.put(
        '/rules/$ruleId/dones/$doneId',
        data: done.toJson(),
      );

      if (response.statusCode != 200) {
        throw Exception('Failed to update done $doneId: ${response.statusCode}');
      }

      return PlantCareDone.fromJson(response.data as Map<String, dynamic>);
    } catch (e) {
      throw Exception('Error updating done $doneId: $e');
    }
  }

  Future<void> deleteDoneById(String ruleId, String doneId) async {
    try {
      final response = await _client.delete('/rules/$ruleId/dones/$doneId');

      if (response.statusCode != 204 && response.statusCode != 200) {
        throw Exception('Failed to delete done $doneId: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error deleting done $doneId: $e');
    }
  }
}
