import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

enum ClassificacaoIMC {
  abaixoDoPeso('Abaixo do peso'),
  pesoNormal('Peso normal'),
  acimaDoPeso('Acima do peso'),
  obesidade('Obesidade');

  const ClassificacaoIMC(this.label);
  final String label;

  static ClassificacaoIMC fromBMI(double imc) {
    if (imc < 18.5) return ClassificacaoIMC.abaixoDoPeso;
    if (imc < 25)   return ClassificacaoIMC.pesoNormal;
    if (imc < 30)   return ClassificacaoIMC.acimaDoPeso;
    return ClassificacaoIMC.obesidade;
  }
}

class _HomePageState extends State<HomePage> {
  int _selectedGender = 0, _height = 0, _weight = 0;
  double _imc = 0;
  ClassificacaoIMC? _classificacao;
  static const List<double> _greyscaleMatrix = <double>[
    0.2126, 0.7152, 0.0722, 0, 0,
    0.2126, 0.7152, 0.0722, 0, 0,
    0.2126, 0.7152, 0.0722, 0, 0,
    0,       0,      0,     1, 0,
  ];

  void _calculateIMC() {
    final w = _weight;
    final h = _height;

    if (w <= 0 || h <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Informe peso e altura válidos')),
      );
      return;
    }

    final imc = w / ((h / 100) * (h / 100));
    _imc = imc;
    _classificacao = ClassificacaoIMC.fromBMI(imc);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Calculadora de IMC",
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.info),
            onPressed: () {
              showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                backgroundColor: Colors.transparent,
                builder: (BuildContext context) {
                  return DraggableScrollableSheet(
                    initialChildSize: 0.9,
                    maxChildSize: 0.9,
                    builder: (_, controller) => Container(
                      decoration: const BoxDecoration(
                          color: Colors.white,
                          borderRadius:
                              BorderRadius.vertical(top: Radius.circular(20))),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: ListView(
                          controller: controller,
                          children: [
                            Center(
                              child: Container(
                                height: 5,
                                width: 40,
                                decoration: BoxDecoration(
                                  color: Colors.black,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                            ),
                            const SizedBox(height: 16),
                            const Text(
                              'Classificações de IMC',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  fontSize: 14, fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(height: 16),
                            const Text(
                              'Menos que 18.5',
                              style: TextStyle(
                                  fontSize: 24, fontWeight: FontWeight.bold, fontFamily: 'Roboto'),
                            ),
                            const SizedBox(height: 8),
                            const Text(
                              'Você está abaixo do peso.', style: TextStyle(fontSize: 18, fontFamily: 'Roboto'),
                            ),
                            const SizedBox(height: 16),
                            const Text(
                              'Entre 18.5 e 24.9',
                              style: TextStyle(
                                  fontSize: 24, fontWeight: FontWeight.bold, fontFamily: 'Roboto'),
                            ),
                            const SizedBox(height: 8),
                            const Text(
                              'Você está com o peso normal.', style: TextStyle(fontSize: 18, fontFamily: 'Roboto'),
                            ),
                            const SizedBox(height: 16),
                            const Text(
                              'Entre 25 e 29.9',
                              style: TextStyle(
                                  fontSize: 24, fontWeight: FontWeight.bold, fontFamily: 'Roboto'),
                            ),
                            const SizedBox(height: 8),
                            const Text(
                              'Você está acima do peso.', style: TextStyle(fontSize: 18, fontFamily: 'Roboto'),
                            ),
                            const SizedBox(height: 16),
                            const Text(
                              '30 ou mais',
                              style: TextStyle(
                                  fontSize: 24, fontWeight: FontWeight.bold, fontFamily: 'Roboto'),
                            ),
                            const SizedBox(height: 8),
                            const Text(
                              'Obesidade.', style: TextStyle(fontSize: 18, fontFamily: 'Roboto'),
                            ),
                            const SizedBox(height: 16),
                          ],
                        ),
                          ),
                    ),
                  );
                },
              );
            },
          ),
        ],
      ),
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.fromLTRB(16, 16, 16,
                16 + MediaQuery.of(context).viewInsets.bottom),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildUI(),
                const SizedBox(height: 16),
                Visibility(
                  visible: _classificacao == null,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 50.0),
                    child: ElevatedButton(
                      onPressed: () {
                        FocusScope.of(context).unfocus();
                        setState(() {
                          _calculateIMC();
                        });
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                      child: const Text("Calcular IMC"),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildUI() {
    return Column(
        children: [
          _genderSelector(),
          SizedBox(height: 25),
          _weight_height_input(),
          if (_classificacao != null) IMC_result(),
        ]
    );
  }

  Widget _genderSelector() {
    return Container(
      child: Row(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Column(
            children: [
              IconButton(
                iconSize: 80,
                onPressed: () {
                  setState(() {
                    _selectedGender = 0;
                  });
                },
                icon: SizedBox(
                  width: 80,
                  height: 80,
                  child: ColorFiltered(
                    colorFilter: _selectedGender == 0
                        ? const ColorFilter.matrix(<double>[
                            1, 0, 0, 0, 0,
                            0, 1, 0, 0, 0,
                            0, 0, 1, 0, 0,
                            0, 0, 0, 1, 0,
                          ])
                        : const ColorFilter.matrix(_greyscaleMatrix),
                    child: Image.asset('images/male.png'),
                  ),
                ),
              ),
              const Text('Masculino', style: TextStyle(fontSize: 14)),
            ],
          ),
          Column(
            children: [
              IconButton(
                iconSize: 80,
                onPressed: () {
                  setState(() {
                    _selectedGender = 1;
                  });
                },
                icon: SizedBox(
                  width: 80,
                  height: 80,
                  child: ColorFiltered(
                    colorFilter: _selectedGender == 1
                        ? const ColorFilter.matrix(<double>[
                      1, 0, 0, 0, 0,
                      0, 1, 0, 0, 0,
                      0, 0, 1, 0, 0,
                      0, 0, 0, 1, 0,
                    ])
                        : const ColorFilter.matrix(_greyscaleMatrix),
                    child: Image.asset('images/female.png'),
                  ),
                ),
              ),
              const Text('Feminino', style: TextStyle(fontSize: 14)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _weight_height_input() {
    return Container(
      child: Row(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Column(
            children: [
              const Text.rich(
                TextSpan(
                  text: 'Seu peso ',
                  style: TextStyle(fontSize: 14),
                  children: [
                    TextSpan(
                      text: '(kg)',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
              SizedBox(
                width: 100,
                child: TextField(
                  onChanged: (value) {
                    setState(() {
                      _weight = int.tryParse(value) ?? _weight;
                    });
                  },
                  keyboardType: TextInputType.number,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 35,
                  ),
                  decoration: const InputDecoration(
                      hintText: "0", border: InputBorder.none),
                ),
              ),
            ],
          ),
          Column(
            children: [
              const Text.rich(
                TextSpan(
                  text: 'Sua altura ',
                  style: TextStyle(fontSize: 14),
                  children: [
                    TextSpan(
                      text: '(cm)',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
              SizedBox(
                width: 100,
                child: TextField(
                  onChanged: (value) {
                    setState(() {
                      _height = int.tryParse(value) ?? _height;
                    });
                  },
                  keyboardType: TextInputType.number,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 35,
                  ),
                  decoration: const InputDecoration(
                      hintText: "0", border: InputBorder.none),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
  Widget IMC_result() {
    return Container(
      child: Column(
        children: [
          const Text('Seu IMC'),
          Text(
            _imc.toStringAsFixed(1),
            style: const TextStyle(
              fontSize: 35,
              fontWeight: FontWeight.bold,
            ),
          ),
          if (_classificacao != null) Text('${_classificacao!.label}'),
          TextButton(
            onPressed: () {
              setState(() {
                _calculateIMC();
              });
            },
            child: const Text(
              'Calcular IMC novamente',
              style: TextStyle(color: Colors.blue),
            ),
          ),
        ],
      )
    );
  }
}
