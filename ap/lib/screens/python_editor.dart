import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class PythonEditorScreen extends StatefulWidget {
  const PythonEditorScreen({super.key});

  @override
  PythonEditorScreenState createState() => PythonEditorScreenState();
}

class PythonEditorScreenState extends State<PythonEditorScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final TextEditingController _codeController = TextEditingController();
  String _output = '';
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _codeController.dispose();
    super.dispose();
  }

  Future<void> _runCode() async {
    setState(() {
      _isLoading = true;
      _output = '';
    });

    final code = _codeController.text;

    try {
      // Using Paiza.io API for running python code
      final response = await http.post(
        Uri.parse('https://api.paiza.io/runners/create'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'source_code': code,
          'language': 'python3',
          'api_key': 'guest',
          'longpoll': true,
          'longpoll_timeout': 20,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final id = data['id'];

        // Poll for result
        final resultResponse = await http.get(
          Uri.parse(
            'https://api.paiza.io/runners/get_details?id=$id&api_key=guest',
          ),
        );

        if (resultResponse.statusCode == 200) {
          final resultData = jsonDecode(resultResponse.body);
          setState(() {
            _output =
                (resultData['stdout'] ?? '') + (resultData['stderr'] ?? '');
          });
        } else {
          setState(() {
            _output = 'Error fetching output.';
          });
        }
      } else {
        setState(() {
          _output = 'Error running code.';
        });
      }
    } catch (e) {
      setState(() {
        _output = 'Exception: $e';
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  Widget _buildTabs() {
    return SafeArea(
      child: Container(
        alignment: Alignment.topRight,
        child: TabBar(
          controller: _tabController,
          indicatorColor: Colors.blue,
          labelColor: Colors.blue,
          unselectedLabelColor: Colors.grey[400],
          indicatorWeight: 3,
          tabs: const [
            Tab(text: 'Code'),
            Tab(text: 'Output'),
          ],
        ),
      ),
    );
  }

  Widget _buildCodeEditor() {
    return Container(
      color: Colors.black,
      child: TextField(
        controller: _codeController,
        style: const TextStyle(
          fontFamily: 'monospace',
          fontSize: 16,
          color: Colors.white,
        ),
        decoration: const InputDecoration(
          border: InputBorder.none,
          contentPadding: EdgeInsets.all(12),
        ),
        maxLines: null,
        expands: true,
      ),
    );
  }

  Widget _buildOutput() {
    return Container(
      color: Colors.black,
      padding: const EdgeInsets.all(12),
      child: SingleChildScrollView(
        child: Text(
          _output,
          style: const TextStyle(
            fontFamily: 'monospace',
            fontSize: 16,
            color: Colors.white,
          ),
        ),
      ),
    );
  }

  Widget _buildRunButton() {
    return Positioned(
      bottom: 20,
      right: 20,
      child: FloatingActionButton(
        onPressed: _isLoading ? null : _runCode,
        backgroundColor: _isLoading ? Colors.grey : Colors.blue,
        child: _isLoading
            ? const CircularProgressIndicator(color: Colors.white)
            : const Icon(Icons.play_arrow),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          Column(
            children: [
              _buildTabs(),
              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  children: [_buildCodeEditor(), _buildOutput()],
                ),
              ),
            ],
          ),
          _buildRunButton(),
        ],
      ),
    );
  }
}
