import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Job Post',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0D5EAF)),
        useMaterial3: false,
      ),
      home: const JobPostScreen(),
    );
  }
}

class JobPostScreen extends StatefulWidget {
  const JobPostScreen({super.key});

  @override
  State<JobPostScreen> createState() => _JobPostScreenState();
}

class _JobPostScreenState extends State<JobPostScreen> {
  final _formKey = GlobalKey<FormState>();

  // Controllers for text inputs
  final _jobTitleController = TextEditingController();
  final _jobDescriptionController = TextEditingController();
  final _companyNameController = TextEditingController(text: 'UVK technologies Pvt Ltd');
  final _keyResponsibilityController = TextEditingController();
  final _skillController = TextEditingController();
  final _workExperienceController = TextEditingController();
  final _companyDescriptionController = TextEditingController(
    text: 'solutions in web, mobile, and enterprise application development. We focus on quality, performance, and client satisfaction.',
  );
  final _workLocationController = TextEditingController();

  // Dropdown values
  String? _selectedJobRole;
  String? _selectedQualification;
  String? _selectedSpecialization;
  String? _selectedJobType;
  String? _selectedSalaryType;
  String? _selectedState;
  String? _selectedCity;
  DateTime? _selectedExpiryDate;

  @override
  void dispose() {
    _jobTitleController.dispose();
    _jobDescriptionController.dispose();
    _companyNameController.dispose();
    _keyResponsibilityController.dispose();
    _skillController.dispose();
    _workExperienceController.dispose();
    _companyDescriptionController.dispose();
    _workLocationController.dispose();
    super.dispose();
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2030),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: Color(0xFF0D5EAF),
              onPrimary: Colors.white,
              surface: Colors.white,
              onSurface: Colors.black,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null && picked != _selectedExpiryDate) {
      setState(() {
        _selectedExpiryDate = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: AnnotatedRegion<SystemUiOverlayStyle>(
        value: const SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: Brightness.light,
          statusBarBrightness: Brightness.dark,
        ),
        child: Column(
          children: [
            _buildHeader(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Job Role *
                      _buildLabel('Job Role *'),
                      const SizedBox(height: 8),
                      _buildDropdown(
                        hint: 'Select Job Role',
                        value: _selectedJobRole,
                        items: const [
                          'Software Developer',
                          'UI/UX Designer',
                          'Project Manager',
                          'Business Analyst',
                          'Data Scientist',
                        ],
                        onChanged: (value) => setState(() => _selectedJobRole = value),
                      ),
                      const SizedBox(height: 20),

                      // Job Title *
                      _buildLabel('Job Title *'),
                      const SizedBox(height: 8),
                      _buildTextField(
                        controller: _jobTitleController,
                        hint: 'Please Enter Job Title.',
                      ),
                      const SizedBox(height: 20),

                      // Job Description *
                      _buildLabel('Job Description *'),
                      const SizedBox(height: 8),
                      _buildTextField(
                        controller: _jobDescriptionController,
                        hint: 'Please Enter Job Description.',
                        maxLines: 5,
                      ),
                      const SizedBox(height: 20),

                      // Qualification *
                      _buildLabel('Qualification *'),
                      const SizedBox(height: 8),
                      _buildDropdown(
                        hint: 'Select Qualification',
                        value: _selectedQualification,
                        items: const [
                          'Bachelor\'s Degree',
                          'Master\'s Degree',
                          'PhD',
                          'Diploma',
                          'High School',
                        ],
                        onChanged: (value) => setState(() => _selectedQualification = value),
                      ),
                      const SizedBox(height: 20),

                      // Specialization *
                      _buildLabel('Specialization *'),
                      const SizedBox(height: 8),
                      _buildDropdown(
                        hint: 'Select Specialization *',
                        value: _selectedSpecialization,
                        items: const [
                          'Computer Science',
                          'Information Technology',
                          'Electronics',
                          'Mechanical',
                          'Civil',
                        ],
                        onChanged: (value) => setState(() => _selectedSpecialization = value),
                      ),
                      const SizedBox(height: 20),

                      // Job Type *
                      _buildLabel('Job Type *'),
                      const SizedBox(height: 8),
                      _buildDropdown(
                        hint: 'Job Type',
                        value: _selectedJobType,
                        items: const [
                          'Full Time',
                          'Part Time',
                          'Contract',
                          'Freelance',
                          'Internship',
                        ],
                        onChanged: (value) => setState(() => _selectedJobType = value),
                      ),
                      const SizedBox(height: 20),

                      // Company/Organization Name *
                      _buildLabel('Company/Organization Name *'),
                      const SizedBox(height: 8),
                      _buildTextField(
                        controller: _companyNameController,
                        hint: 'Company Name',
                      ),
                      const SizedBox(height: 20),

                      // Salary Type *
                      _buildLabel('Salary Type *'),
                      const SizedBox(height: 8),
                      _buildDropdown(
                        hint: 'Select Salary Type',
                        value: _selectedSalaryType,
                        items: const [
                          'Fixed',
                          'Negotiable',
                          'Hourly',
                          'Commission Based',
                        ],
                        onChanged: (value) => setState(() => _selectedSalaryType = value),
                      ),
                      const SizedBox(height: 20),

                      // Key Responsibility (optional)
                      _buildLabel('Key Responsibility'),
                      const SizedBox(height: 8),
                      _buildTextField(
                        controller: _keyResponsibilityController,
                        hint: 'Key Responsibility',
                        maxLines: 5,
                      ),
                      const SizedBox(height: 20),

                      // Skill (optional)
                      _buildLabel('Skill'),
                      const SizedBox(height: 8),
                      _buildTextField(
                        controller: _skillController,
                        hint: 'Enter Your Skills',
                      ),
                      const SizedBox(height: 20),

                      // Work Experience (optional)
                      _buildLabel('Work Experience'),
                      const SizedBox(height: 8),
                      _buildTextField(
                        controller: _workExperienceController,
                        hint: 'Enter Work Experience',
                      ),
                      const SizedBox(height: 20),

                      // Company Description (optional)
                      _buildLabel('Company Description'),
                      const SizedBox(height: 8),
                      _buildTextField(
                        controller: _companyDescriptionController,
                        hint: 'Company Description',
                        maxLines: 4,
                      ),
                      const SizedBox(height: 20),

                      // Post Expiry Date *
                      _buildLabel('Post Expiry Date *'),
                      const SizedBox(height: 8),
                      _buildDatePicker(),
                      const SizedBox(height: 20),

                      // State *
                      _buildLabel('State *'),
                      const SizedBox(height: 8),
                      _buildDropdown(
                        hint: 'Select State',
                        value: _selectedState,
                        items: const [
                          'Maharashtra',
                          'Karnataka',
                          'Delhi',
                          'Gujarat',
                          'Tamil Nadu',
                        ],
                        onChanged: (value) => setState(() => _selectedState = value),
                      ),
                      const SizedBox(height: 20),

                      // City *
                      _buildLabel('City*'),
                      const SizedBox(height: 8),
                      _buildDropdown(
                        hint: 'Select City',
                        value: _selectedCity,
                        items: const [
                          'Mumbai',
                          'Pune',
                          'Bangalore',
                          'Delhi',
                          'Ahmedabad',
                        ],
                        onChanged: (value) => setState(() => _selectedCity = value),
                      ),
                      const SizedBox(height: 20),

                      // Work Location *
                      _buildLabel('Work Location *'),
                      const SizedBox(height: 8),
                      _buildTextField(
                        controller: _workLocationController,
                        hint: 'Please Enter Valid Work Location.',
                      ),
                      const SizedBox(height: 32),

                      // Submit Button
                      _buildSubmitButton(),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ═══════════════════════════════════════════════════════════════
  //  HEADER
  // ═══════════════════════════════════════════════════════════════
  Widget _buildHeader() {
    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFF0D5EAF),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(24),
          bottomRight: Radius.circular(24),
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          child: Row(
            children: [
              IconButton(
                onPressed: () => Navigator.of(context).pop(),
                icon: const Icon(Icons.arrow_back, color: Colors.white, size: 24),
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
              ),
              const SizedBox(width: 12),
              const Text(
                'Job Post',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ═══════════════════════════════════════════════════════════════
  //  FORM FIELD BUILDERS
  // ═══════════════════════════════════════════════════════════════
  Widget _buildLabel(String text) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: Color(0xFF1A1A1A),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
    int maxLines = 1,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(
          color: const Color(0xFFD0D0D0),
          width: 1.5,
        ),
      ),
      child: TextField(
        controller: controller,
        maxLines: maxLines,
        style: const TextStyle(
          fontSize: 15,
          color: Color(0xFF333333),
        ),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(
            fontSize: 15,
            color: Color(0xFFA0A0A0),
            fontWeight: FontWeight.w400,
          ),
          contentPadding: EdgeInsets.symmetric(
            horizontal: 20,
            vertical: maxLines > 1 ? 16 : 18,
          ),
          border: InputBorder.none,
          isDense: true,
        ),
      ),
    );
  }

  Widget _buildDropdown({
    required String hint,
    required String? value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(
          color: const Color(0xFFD0D0D0),
          width: 1.5,
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          hint: Text(
            hint,
            style: const TextStyle(
              fontSize: 15,
              color: Color(0xFFA0A0A0),
              fontWeight: FontWeight.w400,
            ),
          ),
          isExpanded: true,
          icon: const Icon(
            Icons.keyboard_arrow_down,
            color: Color(0xFF666666),
            size: 24,
          ),
          style: const TextStyle(
            fontSize: 15,
            color: Color(0xFF333333),
          ),
          dropdownColor: Colors.white,
          items: items.map((String item) {
            return DropdownMenuItem<String>(
              value: item,
              child: Text(item),
            );
          }).toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }

  Widget _buildDatePicker() {
    return InkWell(
      onTap: () => _selectDate(context),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(30),
          border: Border.all(
            color: const Color(0xFFD0D0D0),
            width: 1.5,
          ),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
        child: Row(
          children: [
            const Icon(
              Icons.calendar_today_outlined,
              color: Color(0xFFA0A0A0),
              size: 20,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                _selectedExpiryDate != null
                    ? '${_selectedExpiryDate!.day}/${_selectedExpiryDate!.month}/${_selectedExpiryDate!.year}'
                    : 'Please Select Job Expiry Date',
                style: TextStyle(
                  fontSize: 15,
                  color: _selectedExpiryDate != null
                      ? const Color(0xFF333333)
                      : const Color(0xFFA0A0A0),
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSubmitButton() {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton(
        onPressed: () {
          // Handle submit
          if (_formKey.currentState!.validate()) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Job Posted Successfully!'),
                backgroundColor: Color(0xFF0D5EAF),
              ),
            );
          }
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF0D5EAF),
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        child: const Text(
          'SUBMIT',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.2,
          ),
        ),
      ),
    );
  }
}