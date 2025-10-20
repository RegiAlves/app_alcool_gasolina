import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _Home();
}

class _Home extends State<Home> {
  final TextEditingController _controllerAlccol = TextEditingController();
  final TextEditingController _controllerGasolina = TextEditingController();
  String _textoResultado = " ";

  void _calcular() {
    double precoAlcool = double.parse(_controllerAlccol.text);
    double precoGasolina = double.parse(_controllerGasolina.text);

    if (precoAlcool == 0 || precoGasolina == 0) {
      setState(() {
        _textoResultado =
            "Por favor inseira números maiores que 0 e que usem pontos(.)";
      });
    } else {
      if ((precoAlcool / precoGasolina >= 0.7)) {
        setState(() {
          _textoResultado = " Melhor abastecer com gasolina";
        });
      } else {
        setState(() {
          _textoResultado = " Melhor abastecer com alcool";
        });
      }
    }
          _limparCampos();

  }

  void _limparCampos() {
    _controllerAlccol.text = "";
    _controllerGasolina.text = "";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Álcool ou Gasolina",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.blue,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(32),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(32),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Padding(
                      padding: const EdgeInsets.only(bottom: 32),
                      child: Image.asset("assets/logo.png")),
                  const Padding(
                    padding: EdgeInsets.only(bottom: 10),
                    child: Text(
                      "Saiba qual a melhor opção para abastecimento do seu carro",
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  TextField(
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: "Preço Álcool, ex: 1.59",
                    ),
                    style: const TextStyle(fontSize: 22),
                    controller: _controllerAlccol,
                  ),
                  TextField(
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: "Preço Gasolina, ex: 3.15",
                    ),
                    style: const TextStyle(fontSize: 22),
                    controller: _controllerGasolina,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: SizedBox(
                      width: double.infinity, // ocupa toda a largura
                      height: 60, // altura do botão (mesma ideia de "quadrado")
                      child: ElevatedButton(
                        onPressed: _calcular,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue,
                          shape: const RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.zero, // sem bordas arredondadas
                          ),
                        ),
                        child: const Text(
                          "Calcular",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 22,
                          ),
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 20),
                    child: Text(
                      _textoResultado,
                      style: const TextStyle(
                          fontSize: 22, fontWeight: FontWeight.bold),
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
