//t2 Core Packages Imports
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';

//t2 Dependencies Imports
//t3 Services
//t3 Models
//t1 Exports

class FileContainer extends StatelessWidget {
  final Map<String, dynamic> file;

  const FileContainer({super.key, required this.file});

  @override
  Widget build(BuildContext context) {
    Future<void> downloadFile() async {
      String fileName = file["fileName"].toString().split(".")[0];
      String fileExtension = file["fileName"].toString().split(".").last;

      try {
        // Get temporary directory
        var dir = await getTemporaryDirectory();
        String filePath = '${dir.path}/$fileName.$fileExtension';
        print("filePath: $filePath");

        // Download the file
        var response = await Dio().download(file["url"], filePath);

        if (response.statusCode == 200) {
          // todo Save to gallery
          // final result = await GallerySaver.saveImage(filePath);
          // if (result != null && result) {
          //   ScaffoldMessenger.of(context).showSnackBar(
          //     SnackBar(content: Text('File saved to gallery: $fileName')),
          //   );
          // } else {
          //   ScaffoldMessenger.of(context).showSnackBar(
          //     const SnackBar(content: Text('Failed to save image to gallery')),
          //   );
          // }
        }
      } catch (e) {
        print('Error downloading file: $e');
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Error downloading file')));
      }
    }

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: ShapeDecoration(
              color: const Color(0xFFFEFCFB),
              shape: RoundedRectangleBorder(
                side: const BorderSide(width: 1, color: Color(0xFFE4E2E1)),
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    const Icon(Icons.file_copy),
                    const SizedBox(width: 8),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          DateFormat(
                            'EEEE, dd MMM yyyy',
                          ).format(file["uploadDate"]),
                        ),
                        Text(file["fileName"].toString().split(".")[0]),
                      ],
                    ),
                  ],
                ),
                IconButton(
                  onPressed: () => downloadFile(),

                  icon: Icon(
                    Icons.download,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
