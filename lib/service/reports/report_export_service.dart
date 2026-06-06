import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:daily_apps/core.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_media_downloader/file_name_format.dart';

class ReportExportService {
  Future<void> exportReportProject() async {
    await requestPermission();
    try {
      final directory = Platform.isAndroid
          ? await getExternalStorageDirectory()
          : await getApplicationDocumentsDirectory();
      final url =
          "${AppConfig.baseUrl}/api/reports/export/generate-report-project?teamId=${AuthService.users?.teams?.teamId.toString()}";

      final response = await http.get(Uri.parse(url), headers: {
        "Content-Type": "application/pdf",
        "Authorization": "Bearer ${AuthService.token}",
      });

      final fileName =
          '${DateTime.now().millisecondsSinceEpoch}_report-project.pdf';

      if (response.statusCode == HttpStatus.ok) {
        final Uint8List bytes = response.bodyBytes;
        final baseStorage = Platform.isAndroid
            ? await getExternalStorageDirectory()
            : await getApplicationDocumentsDirectory();
        doGenerate(directory, fileName, baseStorage, bytes, url);
      }
    } catch (e) {
      // Handle any exceptions (e.g., network errors)
      print("Error fetching data: $e");
      if (e is DioException) {
        if (e.response?.statusCode == 401) Get.offAll(LoginView());
      } // Return an empty list or handle the error as needed
    }
  }

  Future<void> exportReportBacklog() async {
    await requestPermission();
    try {
      final directory = Platform.isAndroid
          ? await getExternalStorageDirectory()
          : await getApplicationDocumentsDirectory();
      final url =
          "${AppConfig.baseUrl}/api/reports/export/generate-report-backlog?teamId=${AuthService.users?.teams?.teamId.toString()}";

      final response = await http.get(Uri.parse(url), headers: {
        "Content-Type": "application/pdf",
        "Authorization": "Bearer ${AuthService.token}",
      });

      final fileName =
          '${DateTime.now().millisecondsSinceEpoch}_report-backlog.pdf';

      if (response.statusCode == HttpStatus.ok) {
        final Uint8List bytes = response.bodyBytes;
        final baseStorage = Platform.isAndroid
            ? await getExternalStorageDirectory()
            : await getApplicationDocumentsDirectory();
        doGenerate(directory, fileName, baseStorage, bytes, url);
      }
    } catch (e) {
      // Handle any exceptions (e.g., network errors)
      print("Error fetching data: $e");
      if (e is DioException) {
        if (e.response?.statusCode == 401) Get.offAll(LoginView());
      } // Return an empty list or handle the error as needed
    }
  }

  Future<void> exportReportTask() async {
    await requestPermission();
    try {
      final directory = Platform.isAndroid
          ? await getExternalStorageDirectory()
          : await getApplicationDocumentsDirectory();
      final url =
          "${AppConfig.baseUrl}/api/reports/export/generate-report-task?teamId=${AuthService.users?.teams?.teamId.toString()}";

      final response = await http.get(Uri.parse(url), headers: {
        "Content-Type": "application/pdf",
        "Authorization": "Bearer ${AuthService.token}",
      });

      final fileName =
          '${DateTime.now().millisecondsSinceEpoch}_report-task.pdf';

      if (response.statusCode == HttpStatus.ok) {
        final Uint8List bytes = response.bodyBytes;
        final baseStorage = Platform.isAndroid
            ? await getExternalStorageDirectory()
            : await getApplicationDocumentsDirectory();
        doGenerate(directory, fileName, baseStorage, bytes, url);
      }
    } catch (e) {
      // Handle any exceptions (e.g., network errors)
      print("Error fetching data: $e");
      if (e is DioException) {
        if (e.response?.statusCode == 401) Get.offAll(LoginView());
      } // Return an empty list or handle the error as needed
    }
  }

  static const MethodChannel _channel = MethodChannel('custom_notifications');
  Future<void> requestPermission() async {
    final PermissionStatus status = await Permission.storage.request();
    final PermissionStatus notificationStatus =
        await Permission.notification.request();
    if (status.isGranted && notificationStatus.isGranted) {
    } else {}
  }

  Future<void> downloadFile(
      String url, String title, String description, String filePath) async {
    try {
      await _channel.invokeMethod('downloadFile', {
        'url': url,
        'title': title,
        'description': description,
        'filePath': filePath
      });
    } on PlatformException catch (e) {
      if (kDebugMode) {
        print('Error downloading file: ${e.message}');
      }
    }
  }

  Future<void> openMediaFile(String filePath) async {
    const platform = MethodChannel('showCustomNotification');
    try {
      final result = await platform.invokeMethod('openMediaFile', {
        'filePath': filePath,
      });
      if (result) {
        if (kDebugMode) {
          print('Media file opened successfully');
        }
      } else {
        if (kDebugMode) {
          print('Failed to open media file');
        }
      }
    } on PlatformException catch (e) {
      if (kDebugMode) {
        print('Error opening media file: ${e.message}');
      }
    }
  }

  Future<void> showCustomNotification(
      String titleMessage, String bodyMessage) async {
    const platform = MethodChannel('showCustomNotification');
    try {
      await platform.invokeMethod('showCustomNotification',
          {'title': titleMessage, 'body': bodyMessage});
    } catch (e) {
      if (kDebugMode) {
        print("Error invoking native method: $e");
      }
    }
  }

  void doGenerate(Directory? directory, String fileName, Directory? baseStorage,
      Uint8List bytes, String url) async {
    ///Android Code
    ///
    /// Android platform logic is there
    /// How to file name is given location is fetch everything is mentioned.

    if (Platform.isAndroid) {
      if (directory?.path == null || directory?.path == '') {
        String fileExtension = FileNameFormat().fileNameExtension(fileName);
        String nameWithoutExtension =
            FileNameFormat().fileNameWithOutExtension(fileName);

        debugPrint('Android fileExtension $fileExtension');
        debugPrint('Android nameWithoutExtension $nameWithoutExtension');
        debugPrint(
            'Android  ${baseStorage?.path}/$nameWithoutExtension.$fileExtension');
        final File file =
            File('${baseStorage?.path}/$nameWithoutExtension.$fileExtension');
        await file.writeAsBytes(bytes);
        await downloadFile(
            url,
            nameWithoutExtension,
            '$nameWithoutExtension.$fileExtension',
            '${baseStorage?.path}/$nameWithoutExtension.$fileExtension');
        if (kDebugMode) {
          print('PDF Downloaded successfully. Path: ${file.path}');
        }
      } else {
        String fileExtension = FileNameFormat().fileNameExtension(fileName);
        String nameWithoutExtension =
            FileNameFormat().fileNameWithOutExtension(fileName);
        final File file =
            File('${directory?.path}/$nameWithoutExtension.$fileExtension');
        await file.writeAsBytes(bytes);
        await downloadFile(url, nameWithoutExtension, nameWithoutExtension,
            '${directory?.path}/$nameWithoutExtension.$fileExtension');
        if (kDebugMode) {
          print('PDF Downloaded successfully. Path: ${file.path}');
        }
      }
    }

    ///iOS Code
    ///
    /// iOS platform logic is there
    /// How to file name is given location is fetch everything is mentioned.

    else if (Platform.isIOS) {
      if (directory?.path == null || directory?.path == '') {
        Directory documents = await getApplicationDocumentsDirectory();
        String fileExtension = FileNameFormat().fileNameExtension(fileName);
        String nameWithoutExtension =
            FileNameFormat().fileNameWithOutExtension(fileName);
        final File file =
            File('${documents.path}/${nameWithoutExtension}.$fileExtension');
        await file.writeAsBytes(bytes);
        await showCustomNotification(
            nameWithoutExtension, nameWithoutExtension);
        await openMediaFile(file.path);
        if (kDebugMode) {
          print('PDF Downloaded successfully. Path: ${file.path}');
        }
      } else {
        String fileExtension = FileNameFormat().fileNameExtension(fileName);
        String nameWithoutExtension =
            FileNameFormat().fileNameWithOutExtension(fileName);
        final File file =
            File('${directory?.path}/$nameWithoutExtension.$fileExtension');
        await file.writeAsBytes(bytes);
        await showCustomNotification(
            nameWithoutExtension, nameWithoutExtension);
        await openMediaFile(file.path);
        if (kDebugMode) {
          print('PDF Downloaded successfully. Path: ${file.path}');
        }
      }
    } else {
      debugPrint('Platform Windows');
    }
  }
}
