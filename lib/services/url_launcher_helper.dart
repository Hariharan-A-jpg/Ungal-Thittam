import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../core/theme/app_colors.dart';

/// Opens an official government scholarship or scheme portal in the device's external browser.
///
/// Validates that the URL has a valid HTTP/HTTPS scheme and domain before attempting to launch.
/// Uses [LaunchMode.externalApplication] so the browser opens outside the Flutter app.
/// Does not prematurely fail based on `canLaunchUrl()` because on some Android configurations
/// `canLaunchUrl` can return false even when the external browser can resolve the intent.
Future<bool> openOfficialPortal(
  BuildContext context,
  String url, {
  bool isTamil = false,
}) async {
  final cleanUrl = url.trim();

  if (cleanUrl.isEmpty) {
    _showErrorSnackBar(
      context,
      isTamil
          ? 'இணையதள முகவரி கிடைக்கவில்லை'
          : 'Application URL is not available',
    );
    return false;
  }

  final Uri? uri = Uri.tryParse(cleanUrl);

  // Validate URL scheme and structure
  if (uri == null ||
      (uri.scheme != 'https' && uri.scheme != 'http') ||
      uri.host.isEmpty) {
    debugPrint('Invalid application URL rejected: "$cleanUrl"');
    _showErrorSnackBar(
      context,
      isTamil ? 'தவறான இணையதள முகவரி' : 'Invalid application URL',
    );
    return false;
  }

  try {
    debugPrint('Attempting to launch official portal: $uri');

    // Attempt direct external application launch
    final bool launched = await launchUrl(
      uri,
      mode: LaunchMode.externalApplication,
    );

    if (!launched) {
      debugPrint('launchUrl returned false for: $uri');
      if (context.mounted) {
        _showErrorSnackBar(
          context,
          isTamil
              ? 'அதிகாரப்பூர்வ இணையதளத்தை திறக்க முடியவில்லை'
              : 'Unable to open the official portal',
        );
      }
      return false;
    }

    return true;
  } catch (e) {
    debugPrint('Failed to open official portal: $e');

    if (context.mounted) {
      _showErrorSnackBar(
        context,
        isTamil
            ? 'அதிகாரப்பூர்வ இணையதளத்தை திறக்க முடியவில்லை'
            : 'Unable to open the official portal',
      );
    }
    return false;
  }
}

void _showErrorSnackBar(BuildContext context, String message) {
  if (context.mounted) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppColors.error,
        duration: const Duration(seconds: 3),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}
