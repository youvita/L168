import 'package:flutter/material.dart';
import 'package:l168/data/di/app_module.dart';
import 'package:l168/data/model/agency_model.dart';
import 'package:l168/views/widgets/buttons/close_button_widget.dart';

class AddAgencyPage extends StatelessWidget {
  final AgencyModel? model;
  final Function(AgencyModel) callback;

  const AddAgencyPage({super.key, required this.model, required this.callback});

  @override
  Widget build(BuildContext context) {
    return FormScreen(model: model, callback: callback,);
  }
}

class FormScreen extends StatefulWidget {
  final AgencyModel? model;
  final Function(AgencyModel) callback;
  const FormScreen({super.key, required this.model, required this.callback});

  @override
  State<FormScreen> createState() => _FormScreenState();
}

class _FormScreenState extends State<FormScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _pwdController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();

  final bool _isPriceValid = true;
  final bool _isPackagePriceValid = true;
  final bool _isDiscountPriceValid = false; // Red indicator as shown in image
  bool _isSavable = false;

  @override
  void initState() {
    _nameController.text = widget.model?.name ?? '';
    _phoneController.text = widget.model?.phone ?? '';
    _addressController.text = widget.model?.addr ?? '';

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.blue[50]!.withValues(alpha: 0.3),
              Colors.white.withValues(alpha: 0.8),
              Colors.pink[50]!.withValues(alpha: 0.2),
            ],
            stops: [0.0, 0.5, 1.0],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Custom App Bar
              Container(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Row(
                  children: [
                    CloseButtonWidget(),
                    Expanded(
                      child: Text(
                        'បន្ថែមភ្នាក់ងារ',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                          color: Colors.black87,
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: () => _save(),
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: _isSavable
                              ? Colors.blue[400]
                              : Colors.grey[400],
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          'រក្សាទុក',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Form Content
              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.all(20),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildFormField(
                          label: 'ឈ្មោះ:',
                          placeholder: 'បញ្ចូលឈ្មោះ',
                          controller: _nameController,
                          isValid: _isPriceValid,
                        ),
                        SizedBox(height: 24),

                        _buildFormField(
                          label: 'លេខទូរស័ព្ទ',
                          placeholder: 'បញ្ចូលលេខទូរស័ព្ទ',
                          controller: _phoneController,
                          isValid: _isPackagePriceValid,
                        ),
                        SizedBox(height: 24),

                        _buildFormField(
                          label: 'លេខសំងាត់',
                          placeholder: 'បញ្ចូលលេខសំងាត់',
                          controller: _pwdController,
                          isValid: _isDiscountPriceValid,
                        ),
                        SizedBox(height: 24),

                        _buildFormField(
                          label: 'អាសយដ្ឋាន',
                          placeholder: 'ឧ. ទួលគោក, ភ្នំពេញ',
                          controller: _addressController,
                          isValid: true,
                          isAddress: true,
                        ),

                        SizedBox(height: 40),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFormField({
    required String label,
    required String placeholder,
    required TextEditingController controller,
    required bool isValid,
    bool isAddress = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: Colors.black87,
          ),
        ),
        SizedBox(height: 8),

        Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
              colors: [
                Colors.blue[100]!.withValues(alpha: 0.3),
                Colors.white.withValues(alpha: 0.8),
                isValid
                    ? Colors.blue[100]!.withValues(alpha: 0.2)
                    : Colors.pink[200]!.withValues(alpha: 0.4),
              ],
            ),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isValid
                  ? Colors.blue[200]!.withValues(alpha: 0.5)
                  : Colors.pink[300]!.withValues(alpha: 0.5),
              width: 1,
            ),
          ),
          child: TextFormField(
            controller: controller,
            style: TextStyle(fontSize: 16, color: Colors.black87),
            decoration: InputDecoration(
              hintText: placeholder.isEmpty ? null : placeholder,
              hintStyle: TextStyle(color: Colors.grey[500], fontSize: 15),
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 14,
              ),
            ),
            onChanged: (value) {
              // Add validation logic here
              _validate();
            },
          ),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _pwdController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  void _validate() {
    _isSavable =
        _nameController.text.isNotEmpty &&
        _phoneController.text.isNotEmpty &&
        _pwdController.text.isNotEmpty;
    setState(() {
      _isSavable;
    });
  }

  void _save() {
    if (_isSavable) {
      final o = widget.model;
      final obj = AgencyModel(
        o?.uid,
        _nameController.text,
        _phoneController.text,
        _pwdController.text,
        o?.status ?? 1,
        _addressController.text,
      );
      restClient.saveAgency(obj).then((value) {
        if(value.succeed == true) {
          obj.uid = value.data;
          widget.callback(obj);
          _close();
        }
      },);
    }
  }

  void _close() {
    Navigator.pop(context);
  }

}
