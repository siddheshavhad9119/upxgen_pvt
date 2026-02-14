import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:upxgen/core/routing/app_router.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();

  final _firstNameCtrl = TextEditingController();
  final _lastNameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _mobileCtrl = TextEditingController();
  final _addressCtrl = TextEditingController();
  final _instituteCtrl = TextEditingController();

  String? _gender;
  String? _qualification;
  String? _specialization;
  String? _state;
  String? _district;
  String? _userType;

  final List<String> states = const [
    "Andhra Pradesh",
    "Arunachal Pradesh",
    "Assam",
    "Bihar",
    "Chhattisgarh",
    "Goa",
    "Gujarat",
    "Haryana",
    "Himachal Pradesh",
    "Jharkhand",
    "Karnataka",
    "Kerala",
    "Madhya Pradesh",
    "Maharashtra",
    "Manipur",
    "Meghalaya",
    "Mizoram",
    "Nagaland",
    "Odisha",
    "Punjab",
    "Rajasthan",
    "Sikkim",
    "Tamil Nadu",
    "Telangana",
    "Tripura",
    "Uttar Pradesh",
    "Uttarakhand",
    "West Bengal",
    "Delhi",
  ];

  final Map<String, List<String>> districts = const {
    "Delhi": ["Central Delhi", "New Delhi", "North Delhi", "South Delhi"],
    "Maharashtra": ["Mumbai", "Pune", "Nagpur", "Nashik"],
    "Karnataka": ["Bengaluru", "Mysuru", "Hubli", "Mangaluru"],
  };

  final List<String> qualifications = const [
    "B.Tech/B.E.",
    "M.Tech/M.E.",
    "B.Sc",
    "M.Sc",
    "BCA",
    "MCA",
    "MBA",
    "PhD",
    "Diploma",
  ];

  final List<String> specializations = const [
    "Computer Science",
    "IT",
    "Mechanical",
    "Electrical",
    "Civil",
    "AI & ML",
    "Data Science",
    "Cyber Security",
  ];

  void _register() {
    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Registration Successful!")));
      context.go(AppRoutes.login);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Student Registration')),
      body: LayoutBuilder(
        builder: (context, constraints) {
          if (constraints.maxWidth > 1200) {
            return _layout(columns: 3, padding: 120);
          } else if (constraints.maxWidth > 600) {
            return _layout(columns: 2, padding: 40);
          }
          return _layout(columns: 1, padding: 20);
        },
      ),
    );
  }

  Widget _layout({required int columns, required double padding}) {
    return Center(
      child: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: padding, vertical: 20),
        child: Card(
          elevation: 3,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: SizedBox(
              height: MediaQuery.of(context).size.height * 0.8,
              child: _registerForm(columns),
            ),
          ),
        ),
      ),
    );
  }

  Widget _registerForm(int columns) {
    final fields = <Widget>[
      _textField(_firstNameCtrl, 'First Name'),
      _textField(_lastNameCtrl, 'Last Name'),
      _textField(_emailCtrl, 'Email', TextInputType.emailAddress),
      _textField(_mobileCtrl, 'Mobile Number', TextInputType.phone),
      _dropdown(
        'Gender',
        const ['Male', 'Female', 'Other'],
        _gender,
        (v) => setState(() => _gender = v),
      ),
      _textField(_addressCtrl, 'Address', null, 3),
      _textField(_instituteCtrl, 'Institute Name'),
      _dropdown(
        'Qualification',
        qualifications,
        _qualification,
        (v) => setState(() => _qualification = v),
      ),
      _dropdown(
        'Specialization',
        specializations,
        _specialization,
        (v) => setState(() => _specialization = v),
      ),
      _dropdown('State', states, _state, (v) {
        setState(() {
          _state = v;
          _district = null;
        });
      }),
      _dropdown(
        'District',
        _state == null ? [] : districts[_state] ?? [],
        _district,
        (v) => setState(() => _district = v),
      ),
      _dropdown(
        'User Type',
        const ['Student', 'Professional'],
        _userType,
        (v) => setState(() => _userType = v),
      ),
    ];

    return Form(
      key: _formKey,
      child: Column(
        children: [
          Expanded(
            child: GridView.count(
              crossAxisCount: columns,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
              childAspectRatio: columns == 1 ? 6.0 : 5.5,
              children: fields,
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 48,
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              onPressed: _register,
              child: const Text('Register'),
            ),
          ),
          const SizedBox(height: 6),
          TextButton(
            onPressed: () => context.go(AppRoutes.login),
            child: const Text('Already have an account? Login'),
          ),
        ],
      ),
    );
  }

  Widget _textField(
    TextEditingController ctrl,
    String label, [
    TextInputType? type,
    int maxLines = 1,
  ]) {
    return TextFormField(
      controller: ctrl,
      keyboardType: type,
      maxLines: maxLines,
      decoration: InputDecoration(
        labelText: label,
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
      ),
      validator: (v) => v == null || v.isEmpty ? 'Required' : null,
    );
  }

  Widget _dropdown(
    String label,
    List<String> items,
    String? value,
    ValueChanged<String?> onChanged,
  ) {
    return DropdownButtonFormField<String>(
      value: value,
      decoration: InputDecoration(
        labelText: label,
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
      ),
      items: items
          .map((e) => DropdownMenuItem<String>(value: e, child: Text(e)))
          .toList(),
      onChanged: onChanged,
      validator: (v) => v == null ? 'Required' : null,
    );
  }

  @override
  void dispose() {
    _firstNameCtrl.dispose();
    _lastNameCtrl.dispose();
    _emailCtrl.dispose();
    _mobileCtrl.dispose();
    _addressCtrl.dispose();
    _instituteCtrl.dispose();
    super.dispose();
  }
}
