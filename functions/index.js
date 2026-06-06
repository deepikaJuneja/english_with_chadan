const {onRequest} = require("firebase-functions/v2/https");
const admin = require("firebase-admin");

admin.initializeApp();

exports.revenueCatWebhook = onRequest(async (req, res) => {
  try {
    const event = req.body.event;

    if (!event) {
      return res.status(400).send("No event");
    }

    const eventType = event.type;
    const uid = event.app_user_id;
    const productId = event.product_id;
    const transactionId = event.transaction_id;
    const price = event.price_in_purchased_currency;
    const currency = event.currency || "INR";
    const time = event.purchased_at_ms;

    console.log("Processing Event:", eventType, "for User:", uid);

    if (
      eventType === "INITIAL_PURCHASE" ||
      eventType === "NON_RENEWING_PURCHASE" ||
      eventType === "RENEWAL"
    ) {
      const userRef = admin.firestore().collection("users").doc(uid);

      // 🔹 1. Save Transaction (History)
      await userRef.collection("transactions").add({
        productId: productId,
        transactionId: transactionId,
        price: price,
        currency: currency,
        purchaseTime: new Date(time),
        serverTimestamp: admin.firestore.FieldValue.serverTimestamp(),
        success: true,
      });

      // 🔹 2. PurchasedCourses Reference
      const purchasedRef = userRef
          .collection("purchasedCourses")
          .doc(productId);

      const expiry = new Date(time);
      expiry.setFullYear(expiry.getFullYear()+1);

      await purchasedRef.set({
        success: true,
        purchaseTime: admin.firestore.FieldValue.serverTimestamp(),
        expiryTime: expiry,
      }, {merge: true});

      console.log("Course access granted:", productId);
    }

    return res.status(200).send("OK");
  } catch (e) {
    console.error("Cloud Function Error:", e);
    return res.status(500).send("Error");
  }
});

