import '../helpers/api_client.dart';
import '../model/pegawai.dart';

class PegawaiService {
  final ApiClient _api = ApiClient();
  Future<List<Pegawai>> listData() async => (await _api.getList('pegawai'))
      .map((e) => Pegawai.fromJson(Map<String, dynamic>.from(e))).toList();
  Future<Pegawai> getById(String id) async => Pegawai.fromJson(await _api.getById('pegawai', id));
  Future<Pegawai> simpan(Pegawai data) async => Pegawai.fromJson(await _api.post('pegawai', data.toJson()));
  Future<Pegawai> ubah(Pegawai data, String id) async => Pegawai.fromJson(await _api.put('pegawai', id, data.toJson()));
  Future<void> hapus(String id) => _api.delete('pegawai', id);
}
