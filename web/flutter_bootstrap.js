if (!window._flutter) {
  window._flutter = {};
}

// Force HTML renderer in legacy engine
_flutter.buildConfig = {
  "engineRevision": "d2913632a4578ee4d0b8b1c4a69888c8a0672c4b",
  "builds": [
    {
      "compileTarget": "dart2js",
      "renderer": "html",
      "mainJsPath": "main.dart.js"
    }
  ]
};

// Load Flutter without service worker
_flutter.loader.load();
