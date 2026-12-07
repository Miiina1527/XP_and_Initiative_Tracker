import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import '../widgets/gm_pf1_reference_tabs.dart';
import '../widgets/gm_pf2_reference_tabs.dart';
import '../widgets/gm_dnd_reference_tabs.dart';
import '../widgets/gm_system_selector.dart';


enum SistemaGM {
  pathfinder1e,
  pathfinder2e,
  dnd5e,
  dnd5e2024,
}

class GMScreen extends StatefulWidget {
  final int? campaignSlot;
  final bool hideSistemaSelector;
  final SistemaGM? initialSistema;

  const GMScreen({super.key, this.campaignSlot, this.hideSistemaSelector = false, this.initialSistema});

  @override
  State<GMScreen> createState() => _GMScreenState();
}

class _GMScreenState extends State<GMScreen> {
  late SistemaGM _sistemaSeleccionado;

  String get _nombreSistema {
    switch (_sistemaSeleccionado) {
      case SistemaGM.pathfinder1e:
        return "system_pathfinder_1e".tr();
      case SistemaGM.pathfinder2e:
        return "system_pathfinder_2e".tr();
      case SistemaGM.dnd5e:
        return "system_dnd_5e_2014".tr();
      case SistemaGM.dnd5e2024:
        return "system_dnd_5e_2024".tr();
    }
  }

  @override
  void initState() {
    super.initState();
    _sistemaSeleccionado = widget.initialSistema ?? SistemaGM.pathfinder1e;
  }

  List<Tab> get _tabs {
    switch (_sistemaSeleccionado) {
      case SistemaGM.pathfinder1e:
        return [
          Tab(text: "combat".tr()),
          Tab(text: "conditions".tr()),
          Tab(text: "equipment".tr()),
          Tab(text: "gm".tr()),
          Tab(text: "skills".tr()),
        ];
      case SistemaGM.pathfinder2e:
        return [
          Tab(text: "basics".tr()),
          Tab(text: "skills".tr()),
          Tab(text: "environment".tr()),
          Tab(text: "gm".tr()),
          Tab(text: "reference".tr()),
        ];
      case SistemaGM.dnd5e:
      case SistemaGM.dnd5e2024:
        return [
          Tab(text: "combat".tr()),
          Tab(text: "conditions".tr()),
          Tab(text: "skills".tr()),
          Tab(text: "gm".tr()),
        ];
    }
  }

  List<Widget> get _tabViews {
    switch (_sistemaSeleccionado) {
      case SistemaGM.pathfinder1e:
        return [
          const CombateTabPF1e(),
          const CondicionesTabPF1e(),
          const EquipoTab(),
          const GMTabPF1e(),
          const HabilidadesTab(),
        ];
      case SistemaGM.pathfinder2e:
        return [
          BasicosTabPF2e(),
          HabilidadesTabPF2e(),
          AmbienteTabPF2e(),
          GMTabPF2e(),
          ReferenceTabPF2e(),
        ];
      case SistemaGM.dnd5e:
        return [
          CombateTabDnD(),
          CondicionesTabDnD(),
          HabilidadesTabDnD(),
          GMTabDnD(),
        ];
      case SistemaGM.dnd5e2024:
        return [
          CombateTabDnD(),
          CondicionesTabDnD(),
          HabilidadesTabDnD(),
          GMTabDnD(),
        ];
    }
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: _tabs.length,
      child: Scaffold(
        appBar: AppBar(
          title: Text('${"gm_screen".tr()} - $_nombreSistema'),
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(100),
            child: Column(
              children: [
                // Selector de sistema
                if (!widget.hideSistemaSelector)
                  GmSystemSelector<SistemaGM>(
                    label: 'system'.tr(),
                    value: _sistemaSeleccionado,
                    options: {
                      SistemaGM.pathfinder1e: 'system_pathfinder_1e'.tr(),
                      SistemaGM.pathfinder2e: 'system_pathfinder_2e'.tr(),
                      SistemaGM.dnd5e: 'system_dnd_5e_2014'.tr(),
                      SistemaGM.dnd5e2024: 'system_dnd_5e_2024'.tr(),
                    },
                    onChanged: (system) =>
                        setState(() => _sistemaSeleccionado = system),
                  ),
                // Tabs
                TabBar(
                  isScrollable: true,
                  tabs: _tabs,
                ),
              ],
            ),
          ),
        ),
        body: TabBarView(
          children: _tabViews,
        ),
      ),
    );
  }
}

