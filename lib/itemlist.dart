import 'items.dart';

class Itemlist {
  List<Items> itemlist = [
    Items(
        image: 'assets/Air_Jordan_1_LowSE.png',
        title: 'Premium Wireless Headphones',
        rate: 5,
        sold: '2.5k',
        location: 'New York, USA',
        price: '199',
        liked: false),
    Items(
        image: 'assets/Jordan_Flight_Court.png',
        title: 'Smart Fitness Watch Pro',
        rate: 4,
        sold: '1.8k',
        location: 'London, UK',
        price: '349',
        liked: true),
    Items(
        image: 'assets/luka_4_PF.png',
        title: 'Portable Bluetooth Speaker',
        rate: 4,
        sold: '950',
        location: 'Tokyo, Japan',
        price: '89',
        liked: false),
    Items(
        image: 'assets/Zion_4_PF.png',
        title: 'Ultra HD Action Camera',
        rate: 5,
        sold: '3.2k',
        location: 'Sydney, Australia',
        price: '279',
        liked: true),
  ];
}