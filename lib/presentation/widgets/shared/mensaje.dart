class Mensaje 
{
  final String texto;
  final bool esMio;

  Mensaje({required this.texto, required this.esMio});
}

List<Mensaje> mensajes = [
  Mensaje(texto: 'Hola cariño', esMio: true),
  Mensaje(texto: 'Buenos dias', esMio: false),
  Mensaje(texto: 'Quedamos a comer?', esMio: true),
  Mensaje(texto: 'A que hora?', esMio: false),
  Mensaje(texto: 'Hola cariño', esMio: true),
  Mensaje(texto: 'ok', esMio: false),
];