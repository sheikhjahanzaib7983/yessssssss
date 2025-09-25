import 'dart:io';

import 'package:csv/csv.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_contacts/flutter_contacts.dart';
import 'package:path_provider/path_provider.dart';

class ContactsScreen extends StatefulWidget {
  const ContactsScreen({super.key});

  @override
  State<ContactsScreen> createState() => _ContactsScreenState();
}

class _ContactsScreenState extends State<ContactsScreen> {
  bool _permissionDenied = false;

  @override
  void initState() {
    super.initState();
    _fetchContacts();
  }

  Future<void> _fetchContacts() async {
    if (!await FlutterContacts.requestPermission(readonly: true)) {
      setState(() => _permissionDenied = true);
    } else {
      await FlutterContacts.getContacts();
      setState(() {});
    }
  }

  Future<void> _exportContacts() async {
    final contacts = await FlutterContacts.getContacts();
    final vcf = contacts.map((c) => c.toVCard()).join('\n');
    final directory = await getExternalStorageDirectory();
    if (directory == null) {
      return;
    }
    final path = '${directory.path}/contacts.vcf';
    final file = File(path);
    await file.writeAsString(vcf);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Contacts exported to $path')),
    );
  }

  Future<void> _mergeVcfFiles() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['vcf'],
      allowMultiple: true,
    );

    if (result != null) {
      List<Contact> allContacts = [];
      for (final file in result.files) {
        if (file.path != null) {
          final vcfContent = await File(file.path!).readAsString();
          final vcards = vcfContent.split('END:VCARD');
          for (final vcard in vcards) {
            if (vcard.trim().isNotEmpty) {
              allContacts.add(Contact.fromVCard('${vcard}END:VCARD'));
            }
          }
        }
      }
      final mergedVcf = allContacts.map((c) => c.toVCard()).join('\n');
      final directory = await getExternalStorageDirectory();
      if (directory == null) {
        return;
      }
      final path = '${directory.path}/merged_contacts.vcf';
      final file = File(path);
      await file.writeAsString(mergedVcf);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Merged contacts saved to $path')),
      );
    }
  }

  Future<void> _deleteAllContacts() async {
    final contacts = await FlutterContacts.getContacts();
    for (final contact in contacts) {
      await contact.delete();
    }
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('All contacts deleted')),
    );
  }

  Future<void> _convertVcfToCsv() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['vcf'],
    );

    if (result != null && result.files.single.path != null) {
      final vcfContent = await File(result.files.single.path!).readAsString();
      final List<Contact> contacts = [];
      final vcards = vcfContent.split('END:VCARD');
      for (final vcard in vcards) {
        if (vcard.trim().isNotEmpty) {
          contacts.add(Contact.fromVCard('${vcard}END:VCARD'));
        }
      }

      List<List<dynamic>> csvData = [
        ['Name', 'Phone', 'Email']
      ];

      for (final contact in contacts) {
        csvData.add([
          contact.displayName,
          contact.phones.isNotEmpty ? contact.phones.first.number : '',
          contact.emails.isNotEmpty ? contact.emails.first.address : '',
        ]);
      }

      final csv = const ListToCsvConverter().convert(csvData);
      final directory = await getExternalStorageDirectory();
      if (directory == null) {
        return;
      }
      final path = '${directory.path}/contacts.csv';
      final file = File(path);
      await file.writeAsString(csv);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Contacts converted to $path')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Contacts Management'),
      ),
      body: _body(),
    );
  }

  Widget _body() {
    if (_permissionDenied) {
      return const Center(child: Text('Permission denied to access contacts.'));
    }
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ElevatedButton(
            onPressed: _exportContacts,
            child: const Text('Export All Contacts (VCF)'),
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: _mergeVcfFiles,
            child: const Text('Merge VCF Files'),
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: _deleteAllContacts,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
            ),
            child: const Text('Delete All Contacts'),
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: _convertVcfToCsv,
            child: const Text('Convert VCF to CSV'),
          ),
        ],
      ),
    );
  }
}
