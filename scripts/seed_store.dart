import 'package:cloud_firestore/cloud_firestore.dart';

void main() async {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;
  final CollectionReference storeCollection = firestore.collection('store_items');

  final items = [
    {
      'id': 'streak_freeze',
      'name': 'Streak Freeze',
      'description': 'Miss a day without losing your streak!',
      'price': 200,
      'iconUrl': 'https://firebasestorage.googleapis.com/v0/b/route-rivals-dev.appspot.com/o/store_icons%2Fstreak_freeze.png?alt=media&token=a1b2c3d4-e5f6-7890-1234-567890abcdef',
      'type': 'consumable',
      'quantity': 1,
    },
    {
      'id': 'nitro_boost',
      'name': 'Nitro Boost',
      'description': 'A small boost for a non-competitive race.',
      'price': 50,
      'iconUrl': 'https://firebasestorage.googleapis.com/v0/b/route-rivals-dev.appspot.com/o/store_icons%2Fnitro_boost.png?alt=media&token=a1b2c3d4-e5f6-7890-1234-567890abcdef',
      'type': 'consumable',
      'quantity': 1,
    },
    {
      'id': 'double_rc_voucher',
      'name': 'Double RC Voucher',
      'description': 'Earn 2x RivalCoins for 1 hour.',
      'price': 100,
      'iconUrl': 'https://firebasestorage.googleapis.com/v0/b/route-rivals-dev.appspot.com/o/store_icons%2Fdouble_rc_voucher.png?alt=media&token=a1b2c3d4-e5f6-7890-1234-567890abcdef',
      'type': 'consumable',
      'quantity': 1,
    },
  ];

  for (var item in items) {
    await storeCollection.doc(item['id']).set(item);
  }

  print('Store seeded successfully!');
}
