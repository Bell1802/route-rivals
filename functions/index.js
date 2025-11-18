const functions = require("firebase-functions");
const admin = require("firebase-admin");

admin.initializeApp();

exports.sendNotification = functions.firestore
  .document("notifications/{notificationId}")
  .onCreate(async (snapshot, context) => {
    const notification = snapshot.data();

    const payload = {
      notification: {
        title: notification.title,
        body: notification.message,
      },
    };

    const user = await admin
      .firestore()
      .collection("users")
      .doc(notification.userId)
      .get();
    const fcmToken = user.data().fcmToken;

    if (fcmToken) {
      await admin.messaging().sendToDevice(fcmToken, payload);
    }
  });
