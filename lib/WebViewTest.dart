import 'dart:ui_web' as ui;
import 'package:flutter/material.dart';
import 'package:web/web.dart' as web;

class WebViewTest extends StatefulWidget {
  @override
  _WebViewTestState createState() => _WebViewTestState();
}

class _WebViewTestState extends State<WebViewTest> {
  final String viewId = 'webview-${DateTime.now().millisecondsSinceEpoch}';
  final String wamiaUrl = 'https://www.wamia.tn/?srsltid=AfmBOorqC9XHpf4bb03lCfWN07mljd8OwFWWlyVajiTiXQP8LCzj2uES';
  
  @override
  void initState() {
    super.initState();
    
    // Enregistrer la factory de vue pour le web
    ui.platformViewRegistry.registerViewFactory(
      viewId,
      (int viewId) {
        final iframe = web.HTMLIFrameElement();
        iframe.src = wamiaUrl;
        iframe.style.border = 'none';
        iframe.style.width = '100%';
        iframe.style.height = '100%';
        iframe.allowFullscreen = true;
        
        // Ajouter les attributs de sécurité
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
        title: Row(
          children: [
            Icon(Icons.language, size: 20),
            SizedBox(width: 8),
            Text('Wamia.tn'),
          ],
        ),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: Icon(Icons.refresh),
            onPressed: () {
              // Actualiser la vue web en la recréant
              setState(() {});
            },
            tooltip: 'Actualiser',
          ),
          IconButton(
            icon: Icon(Icons.open_in_new),
            onPressed: () {
              // Ouvrir dans un nouvel onglet
              web.window.open(wamiaUrl, '_blank');
            },
            tooltip: 'Ouvrir dans un nouvel onglet',
          ),
        ],
      ),
      body: Column(
        children: [
          // Barre d'information
          Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            color: Colors.blue[50],
            child: Row(
              children: [
                Icon(Icons.info_outline, size: 16, color: Colors.blue[700]),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'WebView compatible web utilisant HtmlElementView - Wamia.tn',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.blue[700],
                    ),
                  ),
                ),
              ],
            ),
          ),
          // WebView
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey[300]!),
              ),
              child: HtmlElementView(
                viewType: viewId,
              ),
            ),
          ),
          // Barre de statut
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(8),
            color: Colors.grey[100],
            child: Text(
              'Chargement : www.wamia.tn',
              style: TextStyle(
                fontSize: 10,
                color: Colors.grey[600],
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}