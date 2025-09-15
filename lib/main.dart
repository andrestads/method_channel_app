import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'viewmodel/native_viewmodel.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => NativeViewModel(),
      child: MaterialApp(
        title: 'MethodChannel Demo',
        home: const HomePage(),
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<NativeViewModel>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('MethodChannel (MVVM)'),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            ElevatedButton(
              onPressed: () async {
                await vm.showToast();
                if (vm.lastError != null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Erro: ${vm.lastError}')),
                  );
                }
              },
              child: const Text('Mostrar Toast'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                await vm.showAlertDialog();
                if (vm.lastError != null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Erro: ${vm.lastError}')),
                  );
                }
              },
              child: const Text('Mostrar AlertDialog'),
            ),
          ],
        ),
      ),
    );
  }
}
