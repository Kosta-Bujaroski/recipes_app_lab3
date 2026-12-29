// Мора да биде пред importScripts
self.addEventListener('notificationclick', (event) => {
  event.stopImmediatePropagation();
  event.notification.close();
  event.waitUntil(clients.openWindow('/?random=1'));
});

importScripts('https://www.gstatic.com/firebasejs/10.14.1/firebase-app-compat.js');
importScripts('https://www.gstatic.com/firebasejs/10.14.1/firebase-messaging-compat.js');

firebase.initializeApp({
  apiKey: 'AIzaSyBbP5ze5Y692--nd6MeNA-SXoxa_x3jnT0',
  appId: '1:750571487653:web:ba0cc6bc6c64595d46284c',
  messagingSenderId: '750571487653',
  projectId: 'recipes-app-2f935',
});

firebase.messaging();
