import '../models/analise_model.dart'; // Sobe para 'lib', depois desce para 'models'

class AnaliseService {
  Future<AnaliseModel> analisarTexto(String texto) async {
    // Simula um atraso de processamento
    await Future.delayed(const Duration(milliseconds: 500));

    if (texto.isEmpty) {
      return AnaliseModel(
        caracteres: 0,
        palavras: 0,
        frases: 0,
        vogais: 0,
        consoantes: 0,
      );
    }

    // 1. Caracteres (incluindo espaços e pontuação)
    final caracteres = texto.length;

    // 2. Palavras
    final palavras = texto.split(RegExp(r'\s+')).where((s) => s.isNotEmpty).length;

    // 3. Frases (terminadas por ., !, ?)
    final frases = texto.split(RegExp(r'[.!?]')).where((s) => s.isNotEmpty).length;

    // Texto limpo (apenas letras, minúsculas) para contagem de vogais/consoantes
    final textoLimpo = texto.toLowerCase().replaceAll(RegExp(r'[^a-záéíóúàèìòùãõâêîôû]'), '');

    // 4. Vogais
    final vogais = textoLimpo.replaceAll(RegExp(r'[^aeiouáéíóúàèìòùãõâêîôû]'), '').length;

    // 5. Consoantes
    final totalLetras = textoLimpo.length;
    final consoantes = totalLetras - vogais;

    return AnaliseModel(
      caracteres: caracteres,
      palavras: palavras,
      frases: frases,
      vogais: vogais,
      consoantes: consoantes,
    );
  }
}