const functions = require('firebase-functions');
const admin = require('firebase-admin');
admin.initializeApp();

/**
 * Creates a staff account with custom claims.
 * Admin only (verified via current user's claims).
 */
exports.createStaffAccount = functions.https.onCall(async (data, context) => {
  // Check if caller is an admin
  if (!context.auth || context.auth.token.role !== 'admin') {
    throw new functions.https.HttpsError('permission-denied', 'Only admins can create staff accounts.');
  }

  const { email, displayName, role, barangayId } = data;

  try {
    // 1. Create the Auth user
    const userRecord = await admin.auth().createUser({
      email,
      displayName,
      password: Math.random().toString(36).slice(-12), // Initial random password
    });

    // 2. Set Custom Claims
    await admin.auth().setCustomUserClaims(userRecord.uid, {
      role,
      barangayId,
    });

    // 3. Create the staff profile document
    await admin.firestore().collection('staff').doc(userRecord.uid).set({
      uid: userRecord.uid,
      email,
      displayName,
      role,
      barangayId,
      isActive: true,
      createdAt: admin.firestore.FieldValue.serverTimestamp(),
    });

    return { success: true, uid: userRecord.uid };
  } catch (error) {
    throw new functions.https.HttpsError('internal', error.message);
  }
});

/**
 * Disables a staff account.
 */
exports.disableStaffAccount = functions.https.onCall(async (data, context) => {
  if (!context.auth || context.auth.token.role !== 'admin') {
    throw new functions.https.HttpsError('permission-denied', 'Admin access required.');
  }

  const { uid } = data;
  try {
    await admin.auth().updateUser(uid, { disabled: true });
    await admin.firestore().collection('staff').doc(uid).update({ isActive: false });
    return { success: true };
  } catch (error) {
    throw new functions.https.HttpsError('internal', error.message);
  }
});

/**
 * Enables a staff account.
 */
exports.enableStaffAccount = functions.https.onCall(async (data, context) => {
  if (!context.auth || context.auth.token.role !== 'admin') {
    throw new functions.https.HttpsError('permission-denied', 'Admin access required.');
  }

  const { uid } = data;
  try {
    await admin.auth().updateUser(uid, { disabled: false });
    await admin.firestore().collection('staff').doc(uid).update({ isActive: true });
    return { success: true };
  } catch (error) {
    throw new functions.https.HttpsError('internal', error.message);
  }
});

/**
 * Triggers a password reset email.
 */
exports.resetStaffPassword = functions.https.onCall(async (data, context) => {
  if (!context.auth || context.auth.token.role !== 'admin') {
    throw new functions.https.HttpsError('permission-denied', 'Admin access required.');
  }

  const { email } = data;
  // Firebase Admin SDK doesn't have a direct "sendPasswordResetEmail",
  // but we can generate a link or tell the client to use the client SDK.
  // However, for a "triggered by admin" flow, we usually generate the link.
  try {
    const link = await admin.auth().generatePasswordResetLink(email);
    // In a real app, you might send this via SendGrid/Mailgun.
    // For this prototype, we'll return the fact that it's ready or log it.
    return { success: true, message: 'Password reset link generated. Check logs or integrate email provider.' };
  } catch (error) {
    throw new functions.https.HttpsError('internal', error.message);
  }
});

/**
 * Scheduled function to check for missed appointments.
 * Runs every day at midnight.
 */
exports.checkMissedAppointments = functions.pubsub.schedule('every 24 hours').onRun(async (context) => {
  const now = admin.firestore.Timestamp.now();
  const remindersRef = admin.firestore().collection('follow_up_reminders');

  const snapshot = await remindersRef
    .where('isCompleted', '==', false)
    .where('isMissed', '==', false)
    .where('dueDate', '<', now)
    .get();

  if (snapshot.empty) {
    console.log('No new missed appointments.');
    return null;
  }

  const batch = admin.firestore().batch();
  snapshot.docs.forEach((doc) => {
    batch.update(doc.ref, { isMissed: true });
  });

  await batch.commit();
  console.log(`Updated ${snapshot.size} reminders as missed.`);
  return null;
});

