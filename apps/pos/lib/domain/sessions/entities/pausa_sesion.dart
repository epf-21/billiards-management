class PausaSesion {
  const PausaSesion({
    required this.id,
    required this.sesionJuegoId,
    required this.pausadaEn,
    required this.reanudadaEn,
  });

  final int id;
  final int sesionJuegoId;
  final DateTime pausadaEn;
  final DateTime? reanudadaEn;
}
