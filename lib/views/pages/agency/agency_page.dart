import 'package:flutter/material.dart';
import 'package:l168/views/pages/agency/add_agency_page.dart';
import 'package:l168/views/widgets/buttons/close_button_widget.dart';
import 'package:l168/views/widgets/empty_widget.dart';

import '../../../data/di/app_module.dart';
import '../../../data/model/agency_model.dart';

class AgencyPage extends StatelessWidget {
  const AgencyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ContactListScreen();
  }
}

class ContactListScreen extends StatefulWidget {
  const ContactListScreen({super.key});

  @override
  State<ContactListScreen> createState() => _ContactListScreenState();
}

class _ContactListScreenState extends State<ContactListScreen> {
  final agencyItems = List<AgencyModel>.empty(growable: true);

  @override
  void initState() {
    _getAgencies();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Container(
              color: Colors.white,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                child: Stack(
                  children: [
                    CloseButtonWidget(),
                    Center(
                      child: Text(
                        'ភ្នាក់ងារ',
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 22,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: Stack(
                children: [
                  Visibility(visible: agencyItems.isEmpty, child: EmptyWidget()),
                  ListView.separated(
                    padding: EdgeInsets.symmetric(horizontal: 0, vertical: 8),
                    itemCount: agencyItems.length,
                    separatorBuilder: (context, index) =>
                        Divider(height: 1, color: Colors.grey[200], indent: 72),
                    itemBuilder: (context, index) {
                      final agency = agencyItems[index];
                      return Container(
                        color: Colors.white,
                        child: ListTile(
                          onTap: () => _showAddContactDialog(agency, index),
                          contentPadding: EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 0,
                          ),
                          leading: CircleAvatar(
                            radius: 24,
                            backgroundColor: Colors.blue[600],
                            child: Icon(
                              Icons.person,
                              color: Colors.white,
                              size: 28,
                            ),
                          ),
                          title: Text(
                            agency.name,
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w500,
                              color: Colors.black87,
                            ),
                          ),
                          subtitle: Padding(
                            padding: EdgeInsets.only(top: 4),
                            child: Text(
                              agency.phone,
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.grey[600],
                                letterSpacing: 0.5,
                              ),
                            ),
                          ),
                          trailing: Transform.scale(
                            scale: 0.9,
                            child: Switch(
                              value: agency.status == 1,
                              onChanged: (bool value) {
                                _changeAgencyStatus(agency.uid!);
                                setState(() {
                                  agency.status = value ? 1 : 0;
                                });
                              },
                              activeColor: Colors.white,
                              activeTrackColor: Colors.blue[400],
                              inactiveThumbColor: Colors.white,
                              inactiveTrackColor: Colors.pink[300],
                              materialTapTargetSize:
                                  MaterialTapTargetSize.shrinkWrap,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: GestureDetector(
        onTap: () {
          _showAddContactDialog(null, 0);
        },
        child: Align(
          alignment: Alignment.bottomRight,
          child: Stack(
            alignment: Alignment.center,
            children: [
              SizedBox(
                height: 70,
                width: 70,
                child: Image.asset('assets/images/button_normal.png'),
              ),
              Icon(Icons.add, color: Colors.blueAccent, size: 30),
            ],
          ),
        ),
      ),
    );
  }

  void _showAddContactDialog(AgencyModel? obj, int index) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AddAgencyPage(
          model: obj,
          callback: (p0) {
            if (obj == null) {
              agencyItems.insert(0, p0);
            } else {
              agencyItems[index] = p0;
            }
            setState(() {
              agencyItems;
            });
          },
        ),
      ),
    );
    /*final nameController = TextEditingController();
    final phoneController = TextEditingController();

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Add New Contact'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: InputDecoration(
                  labelText: 'Name',
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 16),
              TextField(
                controller: phoneController,
                decoration: InputDecoration(
                  labelText: 'Phone Number',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.phone,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                if (nameController.text.isNotEmpty &&
                    phoneController.text.isNotEmpty) {
                  setState(() {
                    contacts.add(Contact(
                      name: nameController.text,
                      phoneNumber: phoneController.text,
                    ));
                  });
                  Navigator.pop(context);
                }
              },
              child: Text('Add'),
            ),
          ],
        );
      },
    );*/
  }

  void _getAgencies() {
    restClient.getAgencies().then((value) {
      for (AgencyModel o in value.data ?? []) {
        agencyItems.add(o);
      }
      setState(() {
        agencyItems;
      });
    });
  }

  void _changeAgencyStatus(int uid) {
    restClient.changeAgencyStatus(uid);
  }
}
