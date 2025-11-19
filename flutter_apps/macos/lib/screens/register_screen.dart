
import 'package:flutter/material.dart';

class RegisterScreen extends StatefulWidget {
  @override
  _RegisterScreenState createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState?.validate() ?? false) {
      Navigator.pop(context); // back to login
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Registrasi berhasil (demo)')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Register')),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(controller: _nameCtrl, decoration: InputDecoration(labelText: 'Nama'), validator: (v)=> (v==null || v.isEmpty)?'Isi nama':null),
              SizedBox(height:8),
              TextFormField(controller: _emailCtrl, decoration: InputDecoration(labelText: 'Email'), validator: (v)=> (v==null || v.isEmpty)?'Isi email':null),
              SizedBox(height:8),
              TextFormField(controller: _passCtrl, decoration: InputDecoration(labelText: 'Password'), obscureText: true, validator: (v)=> (v==null || v.length<4)?'Minimal 4 karakter':null),
              SizedBox(height:16),
              ElevatedButton(onPressed: _submit, child: Text('Daftar')),
            ],
          ),
        ),
      ),
    );
  }
}
