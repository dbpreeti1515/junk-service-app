import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:google_fonts/google_fonts.dart';

class PrivacyPolicy extends StatelessWidget {
  final String title;
  final String filePath;

  const PrivacyPolicy({
    super.key,
    required this.title,
    required this.filePath,
  });

  Future<String> _loadHtmlContent(String path) async {
    try {
      return await rootBundle.loadString(path);
    } catch (e) {
      return "<h1>Error Loading Content</h1><p>$e</p>";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        title: Text(
          title,
          style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
        ),
      ),
      body: FutureBuilder<String>(
        future: _loadHtmlContent(filePath),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError ||
              !snapshot.hasData ||
              snapshot.data!.isEmpty) {
            return Center(
              child: Text(
                "Failed to load content.",
                style: GoogleFonts.poppins(fontSize: 16, color: Colors.grey),
              ),
            );
          }

          // Render the loaded HTML content
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: HtmlWidget(
              snapshot.data!,
              textStyle: GoogleFonts.poppins(fontSize: 14),
            ),
          );
        },
      ),
    );
  }
}
