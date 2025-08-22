import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart' as http;

class AdmissionEnquiryFormScreen extends StatefulWidget {
  @override
  State<AdmissionEnquiryFormScreen> createState() =>
      _AdmissionEnquiryFormScreenState();
}

class _AdmissionEnquiryFormScreenState
    extends State<AdmissionEnquiryFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController collegeController = TextEditingController();
  final TextEditingController messageController = TextEditingController();
  String? selectedCourse;
  bool _submitting = false;

  final List<String> courses = [
    'Crash Course',
    'Dropper',
    'Tuition',
    'Capsule',
  ];

  final Color themeColor = const Color(0xFF1A3A6C); // Blue theme
  InputDecoration _input(String label, {IconData? icon, String? hint}) {
    return InputDecoration(
      labelText: label,
      hintText: hint,
      labelStyle: GoogleFonts.poppins(
        color: const Color(0xFF64748B),
        fontSize: 13,
      ),
      hintStyle: GoogleFonts.poppins(
        color: const Color(0xFF94A3B8),
        fontSize: 12,
      ),
      prefixIcon: icon == null
          ? null
          : Container(
              margin: const EdgeInsets.only(left: 8, right: 6),
              decoration: BoxDecoration(
                color: themeColor.withOpacity(0.08),
                borderRadius: BorderRadius.circular(10),
              ),
              alignment: Alignment.center,
              width: 40,
              child: Icon(icon, color: themeColor),
            ),
      prefixIconConstraints: const BoxConstraints(minWidth: 46, minHeight: 46),
      filled: true,
      fillColor: const Color(0xFFF8FAFC),
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: themeColor, width: 1.5),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFFF43F5E), width: 1.2),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFFF43F5E), width: 1.4),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: IconThemeData(color: Colors.grey[900]),
        title: Text(
          'Exponent Classes',
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w700,
            color: Colors.grey[900],
            fontSize: 16,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              margin: const EdgeInsets.fromLTRB(16, 12, 16, 10),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFF1A3A6C), Color(0xFF3D6DB5)],
                ),
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    color: Color(0xFF1A3A6C).withOpacity(0.25),
                    blurRadius: 16,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Admission Enquiry',
                          style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Submit your details for offline admission',
                          style: GoogleFonts.poppins(
                            color: Colors.white.withOpacity(0.95),
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    width: 64,
                    height: 64,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.12),
                          blurRadius: 10,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    alignment: Alignment.center,
                    child: Icon(Icons.school, color: themeColor, size: 32),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
              child: Card(
                elevation: 6,
                shadowColor: Colors.black.withOpacity(0.08),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
                  child: Form(
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    key: _formKey,
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: themeColor.withOpacity(0.10),
                                shape: BoxShape.circle,
                              ),
                              child: Icon(Icons.edit_calendar,
                                  color: themeColor, size: 18),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              'Your Details',
                              style: GoogleFonts.poppins(
                                fontWeight: FontWeight.w600,
                                fontSize: 16,
                                color: const Color(0xFF0F172A),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),
                        TextFormField(
                          controller: nameController,
                          textCapitalization: TextCapitalization.words,
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            color: const Color(0xFF0F172A),
                          ),
                          decoration: _input(
                            'Full Name',
                            icon: Icons.person_outline,
                            hint: 'Enter your full name',
                          ),
                          validator: (v) => (v == null || v.trim().isEmpty)
                              ? 'Please enter your name'
                              : null,
                        ),
                        const SizedBox(height: 14),
                        TextFormField(
                          controller: phoneController,
                          keyboardType: TextInputType.phone,
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            color: const Color(0xFF0F172A),
                          ),
                          decoration: _input(
                            'Phone Number',
                            icon: Icons.phone,
                            hint: '10-digit mobile number',
                          ),
                          validator: (v) {
                            if (v == null || v.trim().isEmpty) {
                              return 'Please enter your phone number';
                            }
                            final digits = v.replaceAll(RegExp(r'[^0-9]'), '');
                            if (digits.length < 10)
                              return 'Enter a valid phone number';
                            return null;
                          },
                        ),
                        const SizedBox(height: 14),
                        TextFormField(
                          controller: emailController,
                          keyboardType: TextInputType.emailAddress,
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            color: const Color(0xFF0F172A),
                          ),
                          decoration: _input(
                            'Email (optional)',
                            icon: Icons.email_outlined,
                            hint: 'you@example.com',
                          ),
                        ),
                        const SizedBox(height: 14),
                        TextFormField(
                          controller: collegeController,
                          textCapitalization: TextCapitalization.words,
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            color: const Color(0xFF0F172A),
                          ),
                          decoration: _input(
                            'College',
                            icon: Icons.school_outlined,
                            hint: 'Enter your college name',
                          ),
                        ),
                        const SizedBox(height: 14),
                        DropdownButtonFormField<String>(
                          decoration: _input(
                            'Select Course',
                            icon: Icons.menu_book,
                          ),
                          value: selectedCourse,
                          items: courses
                              .map((course) => DropdownMenuItem(
                                    value: course,
                                    child: Text(course,
                                        style: GoogleFonts.poppins(
                                            fontWeight: FontWeight.w500)),
                                  ))
                              .toList(),
                          onChanged: (value) {
                            setState(() {
                              selectedCourse = value;
                            });
                          },
                          validator: (value) => value == null || value.isEmpty
                              ? 'Please select a course'
                              : null,
                        ),
                        const SizedBox(height: 14),
                        TextFormField(
                          controller: messageController,
                          textCapitalization: TextCapitalization.sentences,
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            color: const Color(0xFF0F172A),
                          ),
                          decoration: _input(
                            'Message (optional)',
                            icon: Icons.message_outlined,
                            hint: 'Any additional info or questions',
                          ),
                          maxLines: 4,
                        ),
                        const SizedBox(height: 18),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: const Color(0xFFEFF6FF),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: const Color(0xFFDBEAFE)),
                          ),
                          child: Row(
                            children: [
                              Icon(Icons.lock_outline,
                                  color: themeColor, size: 18),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  'Your details are safe with us. We will contact you within 24 hours.',
                                  style: GoogleFonts.poppins(
                                    fontSize: 12,
                                    color: const Color(0xFF1F2937),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 18),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            icon: _submitting
                                ? const SizedBox(
                                    width: 18,
                                    height: 18,
                                    child: CircularProgressIndicator(
                                      color: Colors.white,
                                      strokeWidth: 2,
                                    ),
                                  )
                                : const Icon(Icons.send_rounded, size: 18),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: themeColor,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              elevation: 2,
                            ),
                            onPressed: _submitting
                                ? null
                                : () async {
                                    if (!_formKey.currentState!.validate())
                                      return;
                                    setState(() => _submitting = true);
                                    try {
                                      final response = await http.post(
                                        Uri.parse(
                                            'https://indiawebdesigns.in/app/eduapp/user-app/admission_enquiry.php'),
                                        headers: {
                                          'Content-Type': 'application/json'
                                        },
                                        body: jsonEncode({
                                          'name': nameController.text.trim(),
                                          'number': phoneController.text.trim(),
                                          'email': emailController.text
                                                  .trim()
                                                  .isEmpty
                                              ? null
                                              : emailController.text.trim(),
                                          'college': collegeController.text
                                                  .trim()
                                                  .isEmpty
                                              ? null
                                              : collegeController.text.trim(),
                                          'course': selectedCourse ?? '',
                                          'message': messageController.text
                                                  .trim()
                                                  .isEmpty
                                              ? null
                                              : messageController.text.trim(),
                                        }),
                                      );
                                      final data = jsonDecode(response.body);
                                      if (response.statusCode == 200 &&
                                          data['success'] == true) {
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          const SnackBar(
                                              content: Text(
                                                  'Enquiry submitted successfully!')),
                                        );
                                        nameController.clear();
                                        phoneController.clear();
                                        emailController.clear();
                                        collegeController.clear();
                                        messageController.clear();
                                        setState(() {
                                          selectedCourse = null;
                                        });
                                      } else {
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          SnackBar(
                                              content: Text(data['error'] ??
                                                  'Submission failed.')),
                                        );
                                      }
                                    } catch (e) {
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        SnackBar(
                                            content: Text(
                                                'Network error. Please try again.')),
                                      );
                                    } finally {
                                      setState(() => _submitting = false);
                                    }
                                  },
                            label: Text(
                              _submitting ? 'Submitting...' : 'Submit Enquiry',
                              style: GoogleFonts.poppins(
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 6),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            Center(
              child: Text(
                'Need immediate help? \n Write to support@exponent.edu',
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  fontSize: 12,
                  color: const Color(0xFF6B7280),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
