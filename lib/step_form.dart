import 'package:flutter/material.dart';
import 'page_body.dart';
import 'page_indicator.dart';

class StepForm extends StatefulWidget {
  const StepForm({super.key});

  @override
  State<StepForm> createState() => _StepFormState();
}

class _StepFormState extends State<StepForm> {
  final _stepFormController = PageController();
  int _page = 0;

  final List<Widget> _pagesList = [
    pageBody(
      'https://cdn.pixabay.com/photo/2018/01/09/11/04/dog-3071334_960_720.jpg',
      'Adoção Responsável',
      'Vamos te ajudar a ser um tutor responsável, amigo, e te acompanhar no desenvolvimento do seu amigão.',
    ),
    pageBody(
      'https://cdn.pixabay.com/photo/2020/07/17/06/41/puppy-5413165_960_720.jpg',
      'Em todos os momentos...',
      'Com o nosso app você vai: cadastrar o seu pet com a raça, idade, peso, porte, entender as nuances, e acompanhar a saúde dele.',
    ),
    pageBody(
      'https://cdn.pixabay.com/photo/2018/03/07/19/51/grass-3206938_960_720.jpg',
      'Um ato de amor.',
      'Vamos começar?.',
    ),
  ];

  void _changeStep(bool nextPage) {
    if (_page < 2 && nextPage) {
      setState(() {
        _page++;
      });

      _stepFormController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeIn,
      );
    } else if (_page > 0 && !nextPage) {
      setState(() {
        _page--;
      });

      _stepFormController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeIn,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('AdoÇão Responsável')),
      body: PageView.builder(
        controller: _stepFormController,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: _pagesList.length,
        itemBuilder: (BuildContext context, int index) {
          if (index == 2) {
            // Última página: adiciona botão "Iniciar"
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _pagesList[index],
                const SizedBox(height: 30),
                ElevatedButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => const HomePage()),
                    );
                  },
                  child: const Text("Iniciar"),
                ),
              ],
            );
          }
          // Páginas normais
          return _pagesList[index];
        },
      ),
      bottomNavigationBar: (_page == 2)
          ? null // Não mostra os botões na última página
          : Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextButton(
                  onPressed: () => _changeStep(false),
                  child: const Text('Anterior'),
                ),
                pageIndicator(_page == 0),
                pageIndicator(_page == 1),
                pageIndicator(_page == 2),
                TextButton(
                  onPressed: () => _changeStep(true),
                  child: const Text('Próximo'),
                ),
              ],
            ),
    );
  }
}

// Exemplo de página final (só pra navegação funcionar)
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Tela Principal")),
      body: const Center(
        child: Text("Bem-vindo ao App!", style: TextStyle(fontSize: 24)),
      ),
    );
  }
}
