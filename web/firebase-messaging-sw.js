importScripts("https://www.gstatic.com/firebasejs/10.7.0/firebase-app-compat.js");
importScripts("https://www.gstatic.com/firebasejs/10.7.0/firebase-messaging-compat.js");

firebase.initializeApp({
  apiKey: "AIzaSyA3gLMekP4DoL7GVMz-Ng6KN3TN9OANL1U",
  authDomain: "locato-48303.firebaseapp.com",
  projectId: "locato-48303",
  storageBucket: "locato-48303.firebasestorage.app",
  messagingSenderId: "435382971615",
  appId: "1:435382971615:web:703a7f1e2d6ab8c4adcd6a"
});

const messaging = firebase.messaging();

messaging.onBackgroundMessage((payload) => {
  const title = (payload.notification && payload.notification.title) || (payload.data && payload.data.title) || "Dhondoo To";
  const body = (payload.notification && payload.notification.body) || (payload.data && (payload.data.body || payload.data.message)) || "";
  const icon = (payload.data && (payload.data.imageUrl || payload.data.avatarUrl)) || "/icons/Icon-192.png";
  const deepLink = (payload.data && payload.data.deepLink) || "/";

  const options = {
    body: body,
    icon: icon,
    badge: "/icons/Icon-192.png",
    data: {
      url: deepLink,
      ...payload.data
    }
  };

  return self.registration.showNotification(title, options);
});

self.addEventListener("notificationclick", (event) => {
  event.notification.close();
  const urlToOpen = (event.notification.data && event.notification.data.url) || "/";

  event.waitUntil(
    clients.matchAll({ type: "window", includeUncontrolled: true }).then((windowClients) => {
      for (let i = 0; i < windowClients.length; i++) {
        const client = windowClients[i];
        if (client.url && "focus" in client) {
          client.navigate(urlToOpen);
          return client.focus();
        }
      }
      if (clients.openWindow) {
        return clients.openWindow(urlToOpen);
      }
    })
  );
});
