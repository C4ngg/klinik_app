import '../helpers/api_client.dart';
import '../model/pasien.dart';

class PasienService {
  final ApiClient _api = ApiClient();
  Future<List<Pasien>> listData() async => (await _api.getList('pasien'))
      .map((e) => Pasien.fromJson(Map<String, dynamic>.from(e))).toList();
  Future<Pasien> getById(String id) async => Pasien.fromJson(await _api.getById('pasien', id));
  Future<Pasien> simpan(Pasien data) async => Pasien.fromJson(await _api.post('pasien', data.toJson()));
  Future<Pasien> ubah(Pasien data, String id) async => Pasien.fromJson(await _api.put('pasien', id, data.toJson()));
  Future<void> hapus(String id) => _api.delete('pasien', id);
}
