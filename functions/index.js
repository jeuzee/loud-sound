const functions = require("firebase-functions");
const admin = require("firebase-admin");
admin.initializeApp();

exports.sendCommentNotification = functions.firestore
    .document("likes/{likeId}")
    .onCreate(async (snapshot, context) => {
      const newLike = snapshot.data();
      const likedTrackId = newLike.track_id;
      const likeAuthorId = newLike.uid;

      // Ensure we have a track ID to proceed

      if (!likedTrackId) {
        console.log("Liked object does not have a trackId.");
        return null;
      }

      // 1. Get the original post details to find out who to notify
      let trackAuthorId;
      try {
        const trackRef = admin
            .firestore()
            .collection("tracks")
            .doc(likedTrackId);
        const trackDoc = await trackRef.get();
        if (!trackDoc.exists) {
          console.log(`Post ${likedTrackId} does not exist.`);
          return null;
        }
        trackAuthorId = trackDoc.data().uid;
      } catch (error) {
        console.error("Error fetching post details:", error);
        return null;
      }

      // If the comment author is the same as the post author, don't notify them
      if (trackAuthorId === likeAuthorId) {
        console.log("Comment author is post author, no need to notify.");
        return null;
      }

      // 2. Retrieve the FCM token of the user to be notified (the post author)
      let targetUserFcmToken;
      try {
        const userQuerySnapshot = await admin.firestore()
            .collection("users")
            .where("uid", "==", trackAuthorId)
            .limit(1) // Assuming one user document per uid
            .get();

        if (userQuerySnapshot.empty) {
          console.log(`User document not
               found for track author: ${trackAuthorId}.`);
          return null;
        }

        const trackAuthorDoc = userQuerySnapshot.docs[0];
        targetUserFcmToken = trackAuthorDoc.data().fcm_token;

        if (!targetUserFcmToken) {
          console
              .log(`FCM token not found in
               user document for track author: ${trackAuthorId}.`);
          return null;
        }
      } catch (error) {
        console.error("Error fetching target user FCM token:", error);
        return null;
      }

      // 3. Construct the notification message
      const payload = {
        notification: {
          title: "Your track got liked", body: `Open app"`,
        }, data: {
          trackId: likedTrackId, type: "new_like",
        },
      };

      // 4. Send the message
      try {
        const response = await admin
            .messaging()
            .sendToDevice(targetUserFcmToken, payload);
        console.log("Successfully sent message:", response);
        return null;
      } catch (error) {
        console.error("Error sending message:", error);
        return null;
      }
    });
