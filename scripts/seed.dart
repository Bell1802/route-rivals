import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:routerivals/models/club_model.dart';
import 'package:routerivals/models.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'dart:math';

void main() async {
  // No need to initialize Firebase here, it's done in the app
  final _db = FirebaseFirestore.instance;
  final Random random = Random();

  print('Seeding database...');

  // --- Create Sample Users ---
  final users = [
    UserProfile(
        uid: 'user1',
        email: 'user1@example.com',
        displayName: 'Speedy Gonzales',
        bio: 'The fastest mouse in all of Mexico.',
        profilePictureUrl: '',
        racesCompleted: 0,
        longestDistance: 0,
        fastest1k: 0,
        fastest5k: 0,
        currentStreak: 0,
        streakFreezes: 0,
        lastActivityDate: null,
        followers: [],
        following: [],
        trophies: [],
        clubs: ['club1'],
        credits: 100),
    UserProfile(
        uid: 'user2',
        email: 'user2@example.com',
        displayName: 'Drift King',
        bio: 'Sideways is the only way.',
        profilePictureUrl: '',
        racesCompleted: 0,
        longestDistance: 0,
        fastest1k: 0,
        fastest5k: 0,
        currentStreak: 0,
        streakFreezes: 0,
        lastActivityDate: null,
        followers: [],
        following: [],
        trophies: [],
        clubs: ['club2'],
        credits: 100),
    UserProfile(
        uid: 'user3',
        email: 'user3@example.com',
        displayName: 'Road Runner',
        bio: 'Meep meep!',
        profilePictureUrl: '',
        racesCompleted: 0,
        longestDistance: 0,
        fastest1k: 0,
        fastest5k: 0,
        currentStreak: 0,
        streakFreezes: 0,
        lastActivityDate: null,
        followers: [],
        following: [],
        trophies: [],
        clubs: [],
        credits: 100),
  ];

  for (final user in users) {
    await _db.collection('users').doc(user.uid).set(user.toFirestore());
  }
  print('Added ${users.length} users.');

  // --- Create Sample Official Race Routes ---
  final officialRoutes = [
    OfficialRaceRoute(
      id: 'route1',
      name: 'Sunset Hill Climb',
      description: 'A challenging climb with a beautiful sunset view.',
      startLocation: const LatLng(34.0522, -118.2437), // Los Angeles
      endLocation: const LatLng(34.0622, -118.2537),
      path: [
        const LatLng(34.0522, -118.2437),
        const LatLng(34.0572, -118.2487),
        const LatLng(34.0622, -118.2537),
      ],
      difficulty: 'Hard',
      distanceKm: 5.0,
      targetTimeSeconds: 1200, // 20 minutes
    ),
    OfficialRaceRoute(
      id: 'route2',
      name: 'Downtown Drag',
      description: 'A fast-paced race through the heart of the city.',
      startLocation: const LatLng(40.7128, -74.0060), // New York City
      endLocation: const LatLng(40.7228, -74.0160),
      path: [
        const LatLng(40.7128, -74.0060),
        const LatLng(40.7178, -74.0110),
        const LatLng(40.7228, -74.0160),
      ],
      difficulty: 'Easy',
      distanceKm: 3.0,
      targetTimeSeconds: 600, // 10 minutes
    ),
  ];

  for (final route in officialRoutes) {
    await _db
        .collection('official_routes')
        .doc(route.id)
        .set(route.toFirestore());
  }
  print('Added ${officialRoutes.length} official routes.');

  // --- Create Sample Races ---
  final races = [
    // Races for Sunset Hill Climb (route1)
    Race(
      id: 'race1',
      userId: 'user1',
      userName: 'Speedy Gonzales',
      officialRouteId: 'route1',
      
      timestamp: Timestamp.now(),
      elapsedTime: Duration(minutes: 18, seconds: 30),
      distanceKm: 5.0,
      averageSpeedKph: 16.67,
      kudos: [],
      comments: [],
    ),
    Race(
      id: 'race2',
      userId: 'user2',
      userName: 'Drift King',
      officialRouteId: 'route1',
      
      timestamp: Timestamp.now(),
      elapsedTime: Duration(minutes: 19, seconds: 15),
      distanceKm: 5.0,
      averageSpeedKph: 15.79,
      kudos: [],
      comments: [],
    ),
    Race(
      id: 'race3',
      userId: 'user3',
      userName: 'Road Runner',
      officialRouteId: 'route1',
      
      timestamp: Timestamp.now(),
      elapsedTime: Duration(minutes: 17, seconds: 45),
      distanceKm: 5.0,
      averageSpeedKph: 17.14,
      kudos: [],
      comments: [],
    ),
    // Races for Downtown Drag (route2)
    Race(
      id: 'race4',
      userId: 'user1',
      userName: 'Speedy Gonzales',
      officialRouteId: 'route2',
      
      timestamp: Timestamp.now(),
      elapsedTime: Duration(minutes: 9, seconds: 30),
      distanceKm: 3.0,
      averageSpeedKph: 18.95,
      kudos: [],
      comments: [],
    ),
    Race(
      id: 'race5',
      userId: 'user3',
      userName: 'Road Runner',
      officialRouteId: 'route2',
      
      timestamp: Timestamp.now(),
      elapsedTime: Duration(minutes: 9, seconds: 10),
      distanceKm: 3.0,
      averageSpeedKph: 19.64,
      kudos: [],
      comments: [],
    ),
  ];

  for (final race in races) {
    await _db.collection('races').doc(race.id).set(race.toFirestore());
  }
  print('Added ${races.length} races.');

  // --- Create Sample Clubs ---
  final clubs = [
    Club(
        id: 'club1',
        name: 'The Speed Demons',
        description: 'A club for the fastest drivers in the world.',
        creatorId: 'user1',
        creatorName: 'Speedy Gonzales',
        createdAt: Timestamp.now(),
        memberCount: 1,
        isPublic: true,
        rank: ClubRank.bronze,
        currentWeeklyDistance: 15.0,
        weeklyGoal: 50.0,
        lastGoalReset: Timestamp.now()),
    Club(
        id: 'club2',
        name: 'The Drifters',
        description: 'A club for those who love to go sideways.',
        creatorId: 'user2',
        creatorName: 'Drift King',
        createdAt: Timestamp.now(),
        memberCount: 1,
        isPublic: true,
        rank: ClubRank.silver,
        currentWeeklyDistance: 75.0,
        weeklyGoal: 100.0,
        lastGoalReset: Timestamp.now()),
  ];

  for (final club in clubs) {
    await _db.collection('clubs').doc(club.id).set(club.toFirestore());
  }
  print('Added ${clubs.length} clubs.');

  print('Database seeding complete!');
}