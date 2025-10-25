part of core;

abstract class LaunchUrlUtils {
  LaunchUrlUtils._();

  static Future<void> openGoogleMapsApp(
      {required double latitude, required double longitude, LaunchMode linkLaunchMode = LaunchMode.externalApplication}) async {
    final String googleUrl = "https://www.google.com/maps/search/?api=1&query=$latitude,$longitude";
    if (await canLaunchUrl(Uri.parse(googleUrl))) {
      try {
        await launchUrl(Uri.parse(googleUrl), mode: linkLaunchMode);
      } catch (e) {
        await launchUrl(Uri.parse(googleUrl));
      }
    } else {
      throw 'Could not open the map.';
    }
  }

  static Future<void> openUrl({required String url, LaunchMode linkLaunchMode = LaunchMode.externalApplication}) async {
    if (await canLaunchUrl(Uri.parse(url))) {
      try {
        await launchUrl(Uri.parse(url), mode: linkLaunchMode);
      } catch (e) {
        await launchUrl(Uri.parse(url));
      }
    } else {
      Fluttertoast.showToast(
          msg: appLocalizer.cantOpenLink,
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.TOP,
          backgroundColor: Colors.white,
          textColor: Colors.black,
          fontSize: 14.0);
    }
  }

  static Future<void> openPhoneNumber(
    String phoneNumber,
  ) async {
    try {
      await launchUrl(
        Uri.parse("tel:+966$phoneNumber"),
      );
    } catch (e) {
      Fluttertoast.showToast(
          msg: appLocalizer.cantOpenLink,
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.TOP,
          backgroundColor: Colors.white,
          textColor: Colors.black,
          fontSize: 14.0);
    }
  }

  static Future<void> openInWhatsApp(
    String phoneNumber,
  ) async {
    try {
      if (phoneNumber.startsWith('0')) {
        phoneNumber = phoneNumber.replaceFirst('0', '966');
      } else if (phoneNumber.startsWith('+')) {
        phoneNumber = phoneNumber.replaceFirst('+', '');
      } else if (!phoneNumber.startsWith('966')) {
        phoneNumber = '966$phoneNumber';
      }
      if (Platform.isAndroid) {
        launchUrl(Uri.parse('https://wa.me/$phoneNumber'));
      } else {
        launchUrl(Uri.parse('https://api.whatsapp.com/send?phone=$phoneNumber'));
      }
    } catch (e) {
      Fluttertoast.showToast(
          msg: appLocalizer.cantOpenLink,
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.TOP,
          backgroundColor: Colors.white,
          textColor: Colors.black,
          fontSize: 14.0);
    }
  }

  static Future<void> openEmailAddress(
    String email,
  ) async {
    try {
      final Uri emailLaunchUri = Uri(
        scheme: 'mailto',
        path: email,
        query: _encodeQueryParameters(<String, String>{
          'subject': 'Hi there , From Balacona App',
        }),
      );
      launchUrl(emailLaunchUri);
    } catch (e) {
      Fluttertoast.showToast(
          msg: appLocalizer.cantOpenLink,
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.TOP,
          backgroundColor: Colors.white,
          textColor: Colors.black,
          fontSize: 14.0);
    }
  }

  static String? _encodeQueryParameters(Map<String, String> params) {
    return params.entries.map((MapEntry<String, String> e) => '${Uri.encodeComponent(e.key)}=${Uri.encodeComponent(e.value)}').join('&');
  }
}
