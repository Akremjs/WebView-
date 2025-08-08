import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

// Pour la plateforme web
import 'dart:ui_web' as ui;
import 'package:web/web.dart' as web;

class PlatformWebView extends StatefulWidget {
  final String url;
  final String title;

  const PlatformWebView({
    Key? key,
    required this.url,
    this.title = 'WebView',
  }) : super(key: key);

  @override
  _PlatformWebViewState createState() => _PlatformWebViewState();
}

class _PlatformWebViewState extends State<PlatformWebView> {
  String? webViewId;

  @override
  void initState() {
    super.initState();
    
    if (kIsWeb) {
      _initWebView();
    }
  }

  void _initWebView() {
    // Implémentation web utilisant HtmlElementView
    webViewId = 'webview-${DateTime.now().millisecondsSinceEpoch}';
    
    ui.platformViewRegistry.registerViewFactory(
      webViewId!,
      (int viewId) {
        final iframe = web.HTMLIFrameElement();
        iframe.src = widget.url;
        iframe.style.border = 'none';
        iframe.style.width = '100%';
        iframe.style.height = '100%';
        iframe.allowFullscreen = true;
        
        // Sandbox de sécurité
        iframe.sandbox.add('allow-scripts');
        iframe.sandbox.add('allow-same-origin');
        iframe.sandbox.add('allow-popups');
        iframe.sandbox.add('allow-forms');
        iframe.sandbox.add('allow-downloads');
        
        return iframe;
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
        actions: [
          if (kIsWeb)
            IconButton(
              icon: Icon(Icons.refresh),
              onPressed: () {
                // Actualiser la vue web en la recréant
                setState(() {
                  _initWebView();
                });
              },
            ),
          if (kIsWeb)
            IconButton(
              icon: Icon(Icons.open_in_new),
              onPressed: () {
                web.window.open(widget.url, '_blank');
              },
            ),
        ],
      ),
      body: _buildContent(),
    );
  }

  Widget _buildContent() {
    if (kIsWeb) {
      if (webViewId == null) {
        return Center(child: CircularProgressIndicator());
      }
      
      return Column(
        children: [
          Container(
            padding: EdgeInsets.all(8),
            color: Colors.green[50],
            child: Row(
              children: [
                Icon(Icons.language, size: 16),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Chargement : ${widget.url}',
                    style: TextStyle(fontSize: 12),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: HtmlElementView(viewType: webViewId!),
          ),
        ],
      );
    } else {
      // Pour les plateformes mobiles
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.phone_android, size: 48, color: Colors.orange),
            SizedBox(height: 16),
            Text(
              'Plateforme Mobile',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text(
              'Utilisez webview_flutter pour les plateformes mobiles',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey[600]),
            ),
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: Text('URL'),
                    content: Text(widget.url),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: Text('OK'),
                      ),
                    ],
                  ),
                );
              },
              child: Text('Afficher l\'URL'),
            ),
          ],
        ),
      );
    }
  }
}