import 'dart:io';

import 'package:path_provider/path_provider.dart';

class CounterStorage {
  ///A directory for the app to store files that only it can access. The system
  ///clears the directory only when the app is deleted.
  Future<String> get _localPath async {
    final directory = await getApplicationDocumentsDirectory();
    return directory.path;
  }

  ///Once you know where to store the file,create a reference to the file's full
  ///location. You can use the File class from the dart:io library to achieve this.

  Future<File> get _localFile async {
    final path = await _localPath;
    return File('$path/counter.txt');
  }

  ///Now that you have a File to work with, use it to read and write data. First
  ///write some data to the file. The counter is an integer, but is written to the
  ///file as a string using the '$counter' syntax.
  Future<File> writeCounter(int counter) async {
    final file = await _localFile;

    return file.writeAsString('$counter');
  }


  ///Now that you have some data on disk, you can read it. Once again, use the
  ///File class
  Future<int> readCounter() async{
    try {
      final file = await _localFile;

      final contents = await file.readAsString();
      return int.parse(contents);
    }  catch (e) {
      //If encountering an error, return 0
      return 0;
    }
  }
}