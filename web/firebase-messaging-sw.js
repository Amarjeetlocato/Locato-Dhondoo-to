importScripts("https://www.gstatic.com/firebasejs/10.7.0/firebase-app-compat.js");
importScripts("https://www.gstatic.com/firebasejs/10.7.0/firebase-messaging-compat.js");

firebase.initializeApp({
  apiKey: "AIzaSyDXextmp9vEbDWBEeoXzeLzDw_sGkbBuFs",
  authDomain: "locato-c7a7a.firebaseapp.com",
  projectId: "locato-c7a7a",
  storageBucket: "locato-c7a7a.firebasestorage.app",
  messagingSenderId: "1004247711648",
  appId: "1:1004247711648:web:e3e482aad4c094abc0aec5",
  measurementId: "G-PL80GRGK4V"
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
