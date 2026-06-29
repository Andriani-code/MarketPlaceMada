abstract class VendeurAdminRepository {
  Future<List<Map<String, dynamic>>> getVendeursEnAttente();
  Future<void> updateStatutVendeur(String idVendeur, String nouveauStatut);
}
