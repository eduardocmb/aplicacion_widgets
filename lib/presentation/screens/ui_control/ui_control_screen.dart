import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class UiControlScreen extends StatelessWidget {
  static const String name = "UiControl_screen";
  const UiControlScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Controles de UI')),
      body: _UiControlsView(),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.pop();
        },
        child: Icon(Icons.arrow_back_ios),
      ),
    );
  }
}

class _UiControlsView extends StatefulWidget {
  const _UiControlsView();

  @override
  State<_UiControlsView> createState() => _UiControlsViewState();
}

enum Transportation { car, plane, boat, bike }

class _UiControlsViewState extends State<_UiControlsView> {
  bool isDeveloper = false;
  bool wantsBreakfast = false;
  bool wantsLunch = false;
  bool wantsDinner = false;

  Transportation selectedTransportation = Transportation.car;
  @override
  Widget build(BuildContext context) {
    return ListView(
      physics: const ClampingScrollPhysics(),
      children: [
        SwitchListTile(
          title: Text('Developer Mode: '),
          subtitle: Text('Controles Adicionales'),
          value: isDeveloper,
          onChanged: (value) {
            isDeveloper = !isDeveloper;
            setState(() {});
          },
        ),

        ExpansionTile(
          title: Text('Vehiculo de transporte:'),
          subtitle: Text('$selectedTransportation'),
          children: [
            RadioGroup<Transportation>(
              groupValue: selectedTransportation,
              onChanged: (value) {
                selectedTransportation = value!;
                setState(() {});
              },
              child: Column(
                children: [
                  RadioListTile(
                    value: Transportation.car,
                    title: Text('Carro'),
                  ),
                  RadioListTile(
                    value: Transportation.plane,
                    title: Text('Avion'),
                  ),
                  RadioListTile(
                    value: Transportation.bike,
                    title: Text('Bicicleta'),
                  ),
                  RadioListTile(
                    value: Transportation.boat,
                    title: Text('Bote'),
                  ),
                ],
              ),
            ),
          ],
        ),

        CheckboxListTile(
          title: Text('Incluir Desayuno?'),
          value: wantsBreakfast, onChanged: (value)=>setState(() {
          wantsBreakfast = !wantsBreakfast;
        })),
        CheckboxListTile(
          title: Text('Incluir Almuerzo?'),
          value: wantsLunch, onChanged: (value)=>setState(() {
          wantsLunch = !wantsLunch;
        })),
        CheckboxListTile(
          title: Text('Incluir Cena?'),
          value: wantsDinner, onChanged: (value)=>setState(() {
          wantsDinner = !wantsDinner;
        })),
      ],
    );
  }
}
