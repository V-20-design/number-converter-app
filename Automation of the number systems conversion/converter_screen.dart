import 'package:flutter/material.dart';
import 'package:number_converter_app/services/conversion_service.dart';
import 'package:number_converter_app/widgets/base_selector.dart';
import 'package:number_converter_app/widgets/conversion_result.dart';

class ConverterScreen extends StatefulWidget {
  @override
  _ConverterScreenState createState() => _ConverterScreenState();
}

class _ConverterScreenState extends State<ConverterScreen> {
  final TextEditingController _inputController = TextEditingController();
  int _fromBase = 10;
  Map<String, String> _conversionResults = {};
  final List<Map<String, dynamic>> _conversionHistory = [];

  void _convertNumber() {
    if (_inputController.text.isEmpty) return;
    
    setState(() {
      _conversionResults = ConversionService.getAllConversions(
        _inputController.text,
        _fromBase,
      );
      
      // Add to history
      _conversionHistory.insert(0, {
        'input': _inputController.text,
        'fromBase': _fromBase,
        'results': Map<String, String>.from(_conversionResults),
        'timestamp': DateTime.now(),
      });
      
      // Keep only last 10 history items
      if (_conversionHistory.length > 10) {
        _conversionHistory.removeLast();
      }
    });
  }

  void _clearInput() {
    setState(() {
      _inputController.clear();
      _conversionResults.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Number System Converter'),
        backgroundColor: Colors.blue[700],
        elevation: 0,
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Input Section
            Card(
              elevation: 2,
              child: Padding(
                padding: EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    TextField(
                      controller: _inputController,
                      decoration: InputDecoration(
                        labelText: 'Enter number',
                        border: OutlineInputBorder(),
                        suffixIcon: IconButton(
                          icon: Icon(Icons.clear),
                          onPressed: _clearInput,
                        ),
                      ),
                      onChanged: (value) {
                        if (value.isNotEmpty) {
                          _convertNumber();
                        }
                      },
                    ),
                    SizedBox(height: 16),
                    BaseSelector(
                      selectedBase: _fromBase,
                      onBaseSelected: (base) {
                        setState(() {
                          _fromBase = base;
                        });
                        if (_inputController.text.isNotEmpty) {
                          _convertNumber();
                        }
                      },
                    ),
                    SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: _convertNumber,
                      child: Text('Convert'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue[700],
                        padding: EdgeInsets.symmetric(vertical: 12),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            
            SizedBox(height: 20),
            
            // Results Section
            if (_conversionResults.isNotEmpty)
              ConversionResult(results: _conversionResults),
            
            SizedBox(height: 20),
            
            // History Section
            if (_conversionHistory.isNotEmpty)
              Expanded(
                child: Card(
                  elevation: 2,
                  child: Padding(
                    padding: EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Conversion History',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 8),
                        Expanded(
                          child: ListView.builder(
                            itemCount: _conversionHistory.length,
                            itemBuilder: (context, index) {
                              final item = _conversionHistory[index];
                              return HistoryItem(
                                input: item['input'],
                                fromBase: item['fromBase'],
                                results: item['results'],
                                timestamp: item['timestamp'],
                              );
                            },
                          ),
                        ),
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
}

class HistoryItem extends StatelessWidget {
  final String input;
  final int fromBase;
  final Map<String, String> results;
  final DateTime timestamp;

  const HistoryItem({
    required this.input,
    required this.fromBase,
    required this.results,
    required this.timestamp,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(vertical: 4),
      child: Padding(
        padding: EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '$input (Base $fromBase)',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 4),
            ...results.entries.map((entry) => Text(
              '${entry.key}: ${entry.value}',
              style: TextStyle(fontSize: 12),
            )),
            SizedBox(height: 4),
            Text(
              '${timestamp.hour}:${timestamp.minute.toString().padLeft(2, '0')}',
              style: TextStyle(fontSize: 10, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}