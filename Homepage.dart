import 'package:flutter/material.dart';

import 'package:flutter/services.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("SENA", style: TextStyle(fontSize: 32)),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextField(
                maxLength: 10,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                decoration: InputDecoration(
                  labelText: "Identificacion",
                  hintText: "Solo numeros",
                  icon: Icon(Icons.numbers),
                  border: OutlineInputBorder(),
                  counterText: "",
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextField(
                maxLength: 50,
                inputFormatters: [
                  FilteringTextInputFormatter.allow(
                    RegExp(r"[a-zA-ZáéíóúÁÉÍÓÚñÑ ]"),
                  ),
                ],
                decoration: InputDecoration(
                  labelText: "Nombre Completo",
                  hintText: "Nombre(s) Apellido(s)",
                  icon: Icon(Icons.person),
                  border: OutlineInputBorder(),
                  counterText: "",
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextField(
                decoration: InputDecoration(
                  labelText: "email",
                  hintText: "Tucorreo@gmail.com",
                  icon: Icon(Icons.email),
                  border: OutlineInputBorder(),
                ),
                onChanged: (value) {
                  final emailValido = RegExp(
                    r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                  ).hasMatch(value);

                  if (emailValido) {
                    print("Correo válido");
                  } else {
                    print("Correo no válido");
                  }
                },
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextField(
                decoration: InputDecoration(
                  labelText: "Celular",
                  hintText: "Solo numeros sin espacio",
                  icon: Icon(Icons.phone),
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: ElevatedButton(
                onPressed: () {},
                child: Text("Guardar datos"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
