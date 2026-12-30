import 'package:flutter/material.dart';
import 'package:text_scale_guard/text_scale_guard.dart';

void main() => runApp(
      const MaterialApp(
        home: TextScaleGuard(
          child: Scaffold(
            body: AdaptiveRow(children: [Text('Save'), Text('Cancel')]),
          ),
        ),
      ),
    );
