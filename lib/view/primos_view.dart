import 'package:flutter/material.dart';
import '../controller/primos_controller.dart';
import '../model/primos_model.dart';

class LabelText extends StatelessWidget{
  final String texto;

  LabelText(this.texto, {super.key});

  @override
  Widget build(BuildContext context) {
    return Text(texto,
      textAlign: TextAlign.center,
      style: TextStyle(color: Colors.deepPurple, fontWeight: FontWeight.bold),);
  }
}


class NumberField extends StatelessWidget{
  final TextEditingController controller;
  final String label;

  NumberField({super.key, required this.controller, required this.label});

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: const Icon(Icons.storage_rounded),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.0),
        ),
      ),
    );
  }
}


class PrmButton extends StatelessWidget {
  final String textos;
  final VoidCallback onPressed;

  PrmButton({super.key, required this.textos, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 15),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10.0),
        ),
      ),
      child: Text(textos),
    );
  }
}

class Resultado extends StatelessWidget{
  final String texto;

  Resultado({super.key, required this.texto});
  @override
  Widget build(BuildContext context) {
    return Text(
      texto,
      style: TextStyle(fontSize: 20),
    );
  }


}


class InputNumeros extends StatelessWidget{
  final TextEditingController a;
  final TextEditingController b;

  InputNumeros({super.key, required this.a, required this.b});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        NumberField(controller: a, label: 'Ingrese número A'),
        const SizedBox(height: 15),
        NumberField(controller: b, label: 'Ingrese número B'),
        const SizedBox(height: 15),
      ],
    );
  }
}


//organismo

class PrimosCard extends StatefulWidget{
  @override
  State<PrimosCard> createState() => PrimosCardState();
}

class PrimosCardState extends State<PrimosCard>{
  final TextEditingController controllerA = TextEditingController();
  final TextEditingController controllerB = TextEditingController();

  final PrimosController primosController = PrimosController();

  String resultado = '';

  void _verificar(){
    final res = primosController.procesar(
      controllerA.text,
      controllerB.text,
    );

    setState(() {
      if (res == null) {
        resultado = 'Error en los datos';
      } else {
        resultado = res.resultado == 1
            ? '1'
            : '0';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 15),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [

          LabelText('Primos relativos'),
          const SizedBox(height: 15),

          InputNumeros(
            a: controllerA,
            b: controllerB,
          ),

          PrmButton(
            textos: 'Verificar',
            onPressed: _verificar,
          ),

          const SizedBox(height: 15),
          Resultado(texto: resultado),

        ],
      ),
    );
  }
}

class PrimosPagina extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Primos relativos'),
        centerTitle: true,
        backgroundColor: Colors.lightGreen,
      ),
      body: PrimosCard(),
    );
  }
}
