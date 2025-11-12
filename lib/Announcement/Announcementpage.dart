import 'dart:io';
import 'dart:typed_data';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:mime/mime.dart';

import 'package:churchproject/search.dart'; // keep as you had

class AnnonucementPage extends StatefulWidget {
  const AnnonucementPage({super.key});

  @override
  State<AnnonucementPage> createState() => _AnnonucementPageState();
}

class _AnnonucementPageState extends State<AnnonucementPage> {
  final Aname = TextEditingController();
  final DAName = TextEditingController();
  final Descontoller = TextEditingController();

  // --- file state ---
  PlatformFile? _pickedFile;      // holds file metadata (name/path/bytes)
  Uint8List? _pickedFileBytes;    // only used on web when withData true
  String? _uploadedFileUrl;       // download URL after upload
  double _uploadProgress = 0.0;   // 0.0 - 1.0
  bool _isUploading = false;

  @override
  void dispose() {
    Aname.dispose();
    DAName.dispose();
    Descontoller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isWeb = size.width > 900;

    return Scaffold(
      body: Container(
        width: size.width,
        height: double.infinity,
        decoration: BoxDecoration(
          color: const Color(0xFFFCFCFC),
          image: DecorationImage(
            opacity: 0.5,
            image: const AssetImage('assets/images/church.png'),
            fit: BoxFit.none,
            alignment: Alignment.topCenter,
          ),
        ),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Title
              Padding(
                padding: const EdgeInsets.only(top: 50, left: 50),
                child: Text(
                  "Announcements",
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.w500,
                    fontSize: 21,
                  ),
                ),
              ),

              // Main Container
              Padding(
                padding: EdgeInsets.only(
                  top: 10,
                  left: isWeb ? 130 : 16,
                  right: isWeb ? 0 : 16,
                ),
                child: Container(
                  width: isWeb ? 700 : double.infinity,
                  // on mobile make height dynamic
                  height: isWeb ? 500 : null,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.7),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.only(top: 20, left: 20, right: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Row for Web, Column for Mobile
                        isWeb
                            ? Row(
                                children: [
                                  SizedBox(
                                    width: 300,
                                    height: 47,
                                    child: fixedTextField(
                                      "Announcement",
                                      controller: Aname,
                                    ),
                                  ),
                                  const SizedBox(width: 20),
                                  SizedBox(
                                    width: 300,
                                    height: 47,
                                    child: fixedTextField(
                                      "Date of Announcement",
                                      controller: DAName,
                                    ),
                                  ),
                                ],
                              )
                            : Column(
                                children: [
                                  fixedTextField(
                                    "Announcement",
                                    controller: Aname,
                                  ),
                                  const SizedBox(height: 12),
                                  fixedTextField(
                                    "Date of Announcement",
                                    controller: DAName,
                                  ),
                                ],
                              ),

                        const SizedBox(height: 20),

                        // Description
                        SizedBox(
                          width: isWeb ? 625 : double.infinity,
                          height: isWeb ? 247 : 150,
                          child: fixedTextField2(
                            "Description",
                            controller: Descontoller,
                          ),
                        ),

                        const SizedBox(height: 18),

                        // Selected file preview + progress
                        if (_pickedFile != null) ...[
                          Row(
                            children: [
                              const Icon(Icons.attach_file, size: 18),
                              const SizedBox(width: 8),
                              Flexible(
                                child: Text(
                                  _pickedFile!.name,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(fontSize: 14),
                                ),
                              ),
                              const SizedBox(width: 12),
                              if (_isUploading)
                                SizedBox(
                                  width: 100,
                                  child: LinearProgressIndicator(
                                    value: _uploadProgress,
                                  ),
                                )
                              else if (_uploadedFileUrl != null)
                                const Icon(Icons.check_circle, color: Colors.green),
                            ],
                          ),
                          const SizedBox(height: 12),
                        ],

                        // Buttons (same web layout, stacked for mobile)
                        Padding(
                          padding: const EdgeInsets.only(right: 58, top: 20, bottom: 20),
                          child: isWeb
                              ? Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    SizedBox(
                                      width: 140,
                                      height: 40,
                                      child: OutlinedButton(
                                        style: OutlinedButton.styleFrom(
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(5),
                                          ),
                                          foregroundColor: const Color(0xFF2DB4EB),
                                          side: const BorderSide(color: Color(0xFF2DB4EB)),
                                        ),
                                        // NEW: open file picker
                                        onPressed: pickFile,
                                        child: const Text("+ Upload"),
                                      ),
                                    ),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      children: [
                                        SizedBox(
                                          width: 100,
                                          height: 40,
                                          child: OutlinedButton(
                                            style: OutlinedButton.styleFrom(
                                              shape: RoundedRectangleBorder(
                                                borderRadius: BorderRadius.circular(5),
                                              ),
                                              foregroundColor: const Color(0xFF2DB4EB),
                                              side: const BorderSide(color: Color(0xFF2DB4EB)),
                                            ),
                                            onPressed: () => searchKey.currentState?.updaetAnnouncement(),
                                            child: const Text("Cancel"),
                                          ),
                                        ),
                                        const SizedBox(width: 10),
                                        SizedBox(
                                          width: 100,
                                          height: 40,
                                          child: ElevatedButton(
                                            style: ElevatedButton.styleFrom(
                                              shape: RoundedRectangleBorder(
                                                borderRadius: BorderRadius.circular(5),
                                              ),
                                              backgroundColor: const Color(0xFF2DB4EB),
                                            ),
                                            onPressed: submitAnnouncement,
                                            child: const Text(
                                              "Submit",
                                              style: TextStyle(color: Colors.white),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                )
                              : Column(
                                  children: [
                                    SizedBox(
                                      height: 40,
                                      width: double.infinity,
                                      child: OutlinedButton(
                                        style: OutlinedButton.styleFrom(
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(5),
                                          ),
                                          foregroundColor: const Color(0xFF2DB4EB),
                                          side: const BorderSide(color: Color(0xFF2DB4EB)),
                                        ),
                                        onPressed: pickFile,
                                        child: const Text("+ Upload"),
                                      ),
                                    ),
                                    const SizedBox(height: 12),
                                    SizedBox(
                                      height: 40,
                                      width: double.infinity,
                                      child: OutlinedButton(
                                        style: OutlinedButton.styleFrom(
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(5),
                                          ),
                                          foregroundColor: const Color(0xFF2DB4EB),
                                          side: const BorderSide(color: Color(0xFF2DB4EB)),
                                        ),
                                        onPressed: () => searchKey.currentState?.updaetAnnouncement(),
                                        child: const Text("Cancel"),
                                      ),
                                    ),
                                    const SizedBox(height: 12),
                                    SizedBox(
                                      height: 40,
                                      width: double.infinity,
                                      child: ElevatedButton(
                                        style: ElevatedButton.styleFrom(
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(5),
                                          ),
                                          backgroundColor: const Color(0xFF2DB4EB),
                                        ),
                                        onPressed: submitAnnouncement,
                                        child: const Text(
                                          "Submit",
                                          style: TextStyle(color: Colors.white),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                        ),
                      ],
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  // -----------------------
  // File picking + uploading
  // -----------------------

  /// Opens file picker (any type). On web we pick withData so we can upload bytes.
Future<void> pickFile() async {
  try {
    final result = await FilePicker.platform.pickFiles(
      allowMultiple: false,
      type: FileType.any,
      withData: kIsWeb,
    );

    if (result == null) return;

    final file = result.files.single;
    setState(() {
      _pickedFile = file;
      _pickedFileBytes = file.bytes;
      _uploadedFileUrl = null;
      _uploadProgress = 0.0;
    });
  } catch (e, st) {
    print("❌ PICK FILE FAILED: $e");
    print("📌 STACKTRACE: $st"); // <---- ADD THIS FOR NOW
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('File pick failed: $e')),
    );
  }
}


  /// Upload currently picked file to firebase storage under `uploads/` folder.
  /// Returns the download URL (or null on failure).
  Future<String?> uploadToStorage() async {
    if (_pickedFile == null) return null;

    setState(() {
      _isUploading = true;
      _uploadProgress = 0.0;
    });

    try {
      final fileName =
          '${DateTime.now().millisecondsSinceEpoch}_${_pickedFile!.name}';
      final storageRef = FirebaseStorage.instance.ref().child('uploads/$fileName');

      UploadTask uploadTask;

      if (kIsWeb) {
        // On web we have bytes
        final bytes = _pickedFileBytes!;
        // try to detect mime type
        final contentType = lookupMimeType(_pickedFile!.name) ?? 'application/octet-stream';
        final meta = SettableMetadata(contentType: contentType);
        uploadTask = storageRef.putData(bytes, meta);
      } else {
        // Mobile / desktop: use path
        final path = _pickedFile!.path;
        if (path == null) throw Exception('File path is null (mobile)');
        final file = File(path);
        final contentType = lookupMimeType(path) ?? 'application/octet-stream';
        final meta = SettableMetadata(contentType: contentType);
        uploadTask = storageRef.putFile(file, meta);
      }

      // Listen for progress
      uploadTask.snapshotEvents.listen((TaskSnapshot snap) {
        final prog = snap.bytesTransferred / (snap.totalBytes == 0 ? 1 : snap.totalBytes);
        setState(() {
          _uploadProgress = prog;
        });
      });

      final snapshot = await uploadTask;
      final downloadUrl = await snapshot.ref.getDownloadURL();

      setState(() {
        _uploadedFileUrl = downloadUrl;
        _isUploading = false;
        _uploadProgress = 1.0;
      });

      return downloadUrl;
    } catch (e) {
      setState(() {
        _isUploading = false;
        _uploadProgress = 0.0;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Upload failed: $e')),
      );
      return null;
    }
  }

  // -----------------------
  // Submit announcement (uploads file first if present)
  // -----------------------
  Future<void> submitAnnouncement() async {
    try {
      if (DAName.text.isEmpty || Descontoller.text.isEmpty || Aname.text.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Please Enter Above Fields!")),
        );
        return;
      }

      String? fileUrl = _uploadedFileUrl;

      // If user picked a file but hasn't uploaded yet, upload now.
      if (_pickedFile != null && _uploadedFileUrl == null) {
        final url = await uploadToStorage();
        if (url == null) {
          // upload failed or user cancelled
          return;
        }
        fileUrl = url;
      }

      // Save announcement document
      final firestore = FirebaseFirestore.instance;
      await firestore.collection("Announcements").add({
        'Announcement_name': Aname.text,
        'Date': DAName.text,
        'Description': Descontoller.text,
        'file_url': fileUrl, // may be null
        'file_name': _pickedFile?.name,
        'uploaded_at': FieldValue.serverTimestamp(),
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Announcement added successfully")),
      );

      // reset form
      Aname.clear();
      Descontoller.clear();
      DAName.clear();

      setState(() {
        _pickedFile = null;
        _pickedFileBytes = null;
        _uploadedFileUrl = null;
        _uploadProgress = 0.0;
        _isUploading = false;
      });

      // refresh list in previous page (your existing flow)
      searchKey.currentState?.updaetAnnouncement();
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Something went wrong: $e")),
      );
    }
  }

  // Input field (no blue bg when focused)
  Widget fixedTextField(String hintText, {required TextEditingController controller}) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.white,
        hintText: hintText,
        enabledBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: Color(0xFFCACACA)),
        ),
        focusedBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: Color(0xFFCACACA)), // same as enabled
        ),
      ),
    );
  }

  // Large input field (no blue bg when focused)
  Widget fixedTextField2(String hintText, {required TextEditingController controller}) {
    return TextField(
      controller: controller,
      textAlignVertical: TextAlignVertical.top,
      maxLines: null,
      expands: true,
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.white,
        hintText: hintText,
        enabledBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: Color(0xFFCACACA)),
        ),
        focusedBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: Color(0xFFCACACA)), // same color
        ),
        contentPadding: const EdgeInsets.all(8),
      ),
    );
  }
}
