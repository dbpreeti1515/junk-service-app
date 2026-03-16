import 'dart:convert'; 
import 'package:http/http.dart' as http;

import '../../../utils/logging/logger.dart'; 

class EmailService {
  static const String _sendGridApiUrl = 'https://api.sendgrid.com/v3/mail/send';

  // Make sure you have a verified sender email in your SendGrid account 
  static const String _senderEmail = 'info@dclutter.ie';
  static const String _senderName = "d'clutter";

  static Future<bool> sendQuotePlacedEmail({
    required List<String> targetEmails,
    required String jobType,
    required String jobTitle,
    required String quoteAmount,
    required String quotePlacedOn,
    // required String wasteType,
  }) async {
    final apiKey = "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";

    if (apiKey.isEmpty) {
      TLoggerHelper.error('SendGrid API key not found', null);
      return false;
    }

    if (targetEmails.isEmpty) {
      TLoggerHelper.error('Target email list is empty', null);
      return false;
    }

    const String templateId = 'd-e04b7567a86b4a1680d5469379ac4a95'; 

    final List<Map<String, dynamic>> personalizations = targetEmails
        .map((email) => {
              'to': [
                {'email': email}
              ],
              'dynamic_template_data': {
                'jobType': jobType,
                'jobTitle': jobTitle, 
                'quoteAmount': quoteAmount,
                'quotePlacedOn': quotePlacedOn,
                // 'wasteType':wasteType,
              }
            })
        .toList();

    final Map<String, dynamic> emailData = {
      'personalizations': personalizations,
      'from': {
        'email': _senderEmail,
        'name': _senderName,
      },
      'template_id': templateId,
    };

    const int maxRetries = 3;

    for (int attempt = 1; attempt <= maxRetries; attempt++) {
      try {
        final response = await http.post(
          Uri.parse(_sendGridApiUrl),
          headers: {
            'Authorization': 'Bearer $apiKey',
            'Content-Type': 'application/json',
          },
          body: jsonEncode(emailData),
        );

        if (response.statusCode == 200 || response.statusCode == 202) {
          TLoggerHelper.info(
              'Quote Placed Email sent successfully to ${targetEmails.length} users');
          return true;
        } else {
          TLoggerHelper.error(
              'Failed to send email. Status Code: ${response.statusCode}, Body: ${response.body}',
              null);
          return false; 
        }
      } catch (e) {
        TLoggerHelper.error(
            'Email send attempt $attempt/$maxRetries failed: $e', null);

        if (attempt < maxRetries) {
          await Future.delayed(Duration(seconds: 2 * attempt));
        } else {
          TLoggerHelper.error(
              'All $maxRetries email send attempts failed', null);
          return false;
        }
      }
    }

    return false;
  }
}
