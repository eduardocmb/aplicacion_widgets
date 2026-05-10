import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SnackbarScreen extends StatelessWidget {
  static const String name = "Snackbar_screen";
  const SnackbarScreen({super.key});

  void ShowSnackBar(BuildContext context) {
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('HOla mundo')));
  }

  void openDialog(BuildContext context){
    showDialog(context: context,
     barrierDismissible: false,
     builder: (context)=>AlertDialog(
      title: Text('Estas seguro'),
      content: Text('Adipisicing ea id qui proident eiusmod aute amet est. Est consectetur dolor eiusmod cupidatat occaecat mollit amet non quis tempor nulla ad do. Aliqua non tempor aliqua in. Adipisicing dolor incididunt commodo do ipsum. Esse commodo sit ullamco proident fugiat mollit ullamco elit sunt. Qui cupidatat elit tempor in et nulla ad ipsum voluptate adipisicing pariatur. Non reprehenderit minim do non quis voluptate sit ad ut pariatur nostrud est et excepteur.'),
      actions: [
        TextButton(onPressed: ()=>context.pop(), child: Text('Cancelar')),
        FilledButton(onPressed: ()=>context.pop(),
         child: Text('Aceptar'))
      ],
    ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Snackbars y dialogos')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FilledButton.tonal(
              onPressed: () {
                showAboutDialog(context: context,
                children: [
                  Text('Occaecat minim dolore ullamco laborum enim cupidatat eiusmod reprehenderit. Ea veniam qui labore ullamco exercitation sit qui labore exercitation laboris officia. Incididunt elit irure sunt ex laborum elit enim ut ut nulla voluptate.')
                ]);
              },
              child: Text('Licencias Usadas'),
            ),
            FilledButton.tonal(
              onPressed: ()=>openDialog(context),
              child: Text('Mostrar dialogo'),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        label: Text('Mostrar Snackbar'),
        onPressed: () => ShowSnackBar(context),
        icon: Icon(Icons.remove_red_eye),
      ),
    );
  }
}
