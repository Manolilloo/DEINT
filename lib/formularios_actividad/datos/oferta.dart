class Oferta {
  // Datos que voy a recoger en el formulario y luego mostrar en detalles
  final String tituloPuesto;
  final bool esRemoto;
  final List<String> tecnologias;
  final int salarioDesde;
  final int salarioHasta;

  // Para crear una oferta con todos sus datos
  Oferta({
    required this.tituloPuesto,
    required this.esRemoto,
    required this.tecnologias,
    required this.salarioDesde,
    required this.salarioHasta,
  });
}
