import 'package:dumadapat_listview_continuation/items.dart' show Items;
import 'package:dumadapat_listview_continuation/itemlist.dart';
import 'package:flutter/material.dart';

class Itemview extends StatefulWidget {
  const Itemview({super.key});

  @override
  State<Itemview> createState() => _ItemviewState();
}

class _ItemviewState extends State<Itemview> {
  Itemlist items = Itemlist();
  TextEditingController titleController = TextEditingController();
  TextEditingController priceController = TextEditingController();
  TextEditingController rateController = TextEditingController();
  TextEditingController soldController = TextEditingController();
  TextEditingController locationController = TextEditingController();
  String? selectedImage;
  
  List<String> availableImages = [
    'assets/Air_Jordan_1_LowSE.png',
    'assets/Jordan_Flight_Court.png',
    'assets/luka_4_PF.png',
    'assets/Zion_4_PF.png',
    'assets/nikevomeroplus.png',
    'assets/zoomfly6.png',
  ];

  showAddDialog(context) {
    String? dialogSelectedImage = selectedImage;
    return showDialog(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              content: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: titleController,
                      decoration: const InputDecoration(hintText: 'Input Item Title'),
                    ),
                    SizedBox(height: 15),
                    TextField(
                      controller: priceController,
                      decoration: const InputDecoration(hintText: 'Input Item Price'),
                    ),
                    SizedBox(height: 15),
                    TextField(
                      controller: rateController,
                      decoration: const InputDecoration(hintText: 'Input Rating (1-5)'),
                      keyboardType: TextInputType.number,
                    ),
                    SizedBox(height: 15),
                    TextField(
                      controller: soldController,
                      decoration: const InputDecoration(hintText: 'Input Items Sold'),
                    ),
                    SizedBox(height: 15),
                    TextField(
                      controller: locationController,
                      decoration: const InputDecoration(hintText: 'Input Location'),
                    ),
                    SizedBox(height: 15),
                    DropdownButtonFormField<String>(
                      value: dialogSelectedImage,
                      decoration: const InputDecoration(hintText: 'Select Image Asset'),
                      items: availableImages.map((String image) {
                        return DropdownMenuItem<String>(
                          value: image,
                          child: Text(image.split('/').last),
                        );
                      }).toList(),
                      onChanged: (String? value) {
                        setDialogState(() {
                          dialogSelectedImage = value;
                        });
                      },
                    ),
                    SizedBox(height: 15),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          child: const Text('Cancel'),
                        ),
                        TextButton(
                          onPressed: () {
                            selectedImage = dialogSelectedImage;
                            addItem();
                          },
                          child: const Text('Save'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

addItem() {
    Items newItem = Items(
      image: selectedImage ?? 'assets/Air_Jordan_1_LowSE.png',
      title: titleController.text,
      rate: int.tryParse(rateController.text) ?? 0,
      sold: soldController.text,
      location: locationController.text,
      price: priceController.text,
      liked: false,
    );

    setState(() {
      items.itemlist.add(newItem);
      Navigator.pop(context);
      titleController.clear();
      priceController.clear();
      rateController.clear();
      soldController.clear();
      locationController.clear();
      selectedImage = null;
    });
  }

  Widget starsYellow(i) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      for (int x = 0; x < i; x++)
        const Icon(Icons.star, color: Colors.yellow, size: 20),
      for (int y = 0; y < 5 - i; y++)
        const Icon(Icons.star, color: Colors.grey, size: 20),
    ],
  );

  Widget listTile(Items item) => ListTile(
    leading: Image.asset(item.image),
    title: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          item.title,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Price: \$${item.price}',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
            Text(
              'Sold: ${item.sold}',
              style: TextStyle(
                fontSize: 14,
              ),
            ),
          ],
        ),
        SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Rating: ',
                  style: TextStyle(
                    fontSize: 14,
                  ),
                ),
                starsYellow(item.rate),
              ],
            ),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.location_on, size: 16, color: Colors.grey),
                SizedBox(width: 4),
                Text(
                  item.location,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ],
        ),
      ],
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'List of Items',
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.blue,
        actions: [
          IconButton(
            onPressed: () {
              showAddDialog(context);
            },
            icon: Icon(Icons.add),
          )
        ],
      ),
      body: ListView(
        children: items.itemlist.asMap().entries.map((entry) {
          int index = entry.key;
          Items item = entry.value;
          return Column(
            children: [
              listTile(item),
              if (index < items.itemlist.length - 1)
                Divider(
                  height: 1,
                  thickness: 1,
                  color: Colors.grey[300],
                ),
            ],
          );
        }).toList(),
      ),
    );
  }
}
