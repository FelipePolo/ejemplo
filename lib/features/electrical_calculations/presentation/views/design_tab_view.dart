import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/design_viewmodel.dart';
import '../widgets/support_data_table.dart';
import '../widgets/support_input_form.dart';

/// Design tab view containing the support input form and data table
class DesignTabView extends StatefulWidget {
  const DesignTabView({super.key});

  @override
  State<DesignTabView> createState() => _DesignTabViewState();
}

class _DesignTabViewState extends State<DesignTabView> {
  @override
  void initState() {
    super.initState();
    // Load supports when the view is initialized
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<DesignViewModel>().loadSupports();
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: const [
          // Support Input Form
          SupportInputForm(),
          SizedBox(height: 24),
          // Support Data Table
          SupportDataTable(),
        ],
      ),
    );
  }
}
