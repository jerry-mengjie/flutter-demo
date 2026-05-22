const Map<String, String> stringsEn = <String, String>{
  'app.title': 'Flutter Demo',
  'home.title': 'Home',
  'profile.title': 'Profile',
  'setting.title': 'Settings',
  'home.itemPrefix': 'Home item',
  'common.lazyBuildHint': 'This tab builds when visited.',
  'profile.pageTitle': 'Profile page',
  'profile.hint': 'Initialized when switched to this tab.',
  'network.title': 'Network', // Network tab title.
  'network.showLoadingTitle': 'Show loading', // Loading switch title.
  'network.showLoadingSubtitle':
      'Show global loading state while requesting.', // Loading switch subtitle.
  'network.showErrorTitle':
      'Show error handling', // Error handling switch title.
  'network.showErrorSubtitle':
      'Trigger global error message when request fails.', // Error handling switch subtitle.
  'network.enableDedupeTitle': 'Dedupe same request', // Dedupe switch title.
  'network.enableDedupeSubtitle':
      'Block duplicated request in concurrent calls.', // Dedupe switch subtitle.
  'network.sendSingleRequestButton':
      'Send single request', // Single request button text.
  'network.sendDuplicateRequestButton':
      'Send duplicate request test', // Duplicate request button text.
  'network.loading': 'Loading...', // Loading state text.
  'network.idle': 'Idle', // Idle state text.
  'network.resultTitle': 'Request result', // Result section title.
  'store.title': 'Store', // Store tab title.
  'store.rootDirTitle': 'MMKV root directory', // MMKV root directory title.
  'store.counterTitle': 'Counter (Riverpod + MMKV)', // Counter section title.
  'store.decrementButton': 'Decrement and cache', // Decrement button text.
  'store.incrementButton': 'Increment and cache', // Increment button text.
  'store.textTitle': 'Text persistence', // Text persistence section title.
  'store.inputLabel': 'Input text', // Input field label text.
  'store.inputHint': 'Type text and save to MMKV', // Input field hint text.
  'store.saveTextButton': 'Save text to cache', // Save text button text.
  'store.clearCacheButton': 'Clear Store cache', // Clear cache button text.
  'store.savedTextTitle': 'Saved text', // Saved text title.
  'store.emptyText': 'No saved content yet', // Empty text placeholder.
  'setting.themeSwitchTitle': 'Black/White theme',
  'setting.themeSwitchSubtitle': 'Switch between black and white style.',
  'setting.localeSwitchTitle': 'Language',
  'setting.localeSwitchSubtitle': 'Switch between Chinese and English.',
  'setting.darkModeLabel': 'Dark',
  'setting.lightModeLabel': 'Light',
  'setting.englishLabel': 'English',
  'setting.chineseLabel': 'Chinese',
  'memoryLeak.title': 'Memory Leak',
  'memoryLeak.timerTitle': 'Timer Leak',
  'memoryLeak.timerSubtitle': 'Periodic timer not cancelled, held by static ref',
  'memoryLeak.timerDesc': 'Starts a periodic timer (every 1s) and stores it in a static list. Going back intentionally does NOT cancel the timer — it keeps running, held alive by the static reference.',
  'memoryLeak.timerTicks': 'Timer ticks: {0}',
  'memoryLeak.streamTitle': 'StreamController Leak',
  'memoryLeak.streamSubtitle': 'StreamController not closed, stream stays active',
  'memoryLeak.streamDesc': 'Creates a StreamController with a timer pushing data. Going back intentionally does NOT close the controller — the stream keeps emitting events, held by the static reference.',
  'memoryLeak.streamValue': 'Stream event: {0}',
  'memoryLeak.textControllerTitle': 'TextEditingController Leak',
  'memoryLeak.textControllerSubtitle': 'Controller not disposed, listeners left behind',
  'memoryLeak.textControllerDesc': 'Creates a TextEditingController stored in a static list with a listener attached. Going back intentionally does NOT dispose the controller — it and its listener are held by the static reference.',
  'memoryLeak.textInputLabel': 'Type to trigger listener',
  'memoryLeak.textInputHint': 'Type here and check console output',
  'memoryLeak.animationTitle': 'AnimationController Leak',
  'memoryLeak.animationSubtitle': 'AnimationController not disposed, object lingers',
  'memoryLeak.animationDesc': 'Creates an AnimationController stored in a static list with a progress listener. Going back intentionally does NOT dispose — while the ticker dies with the state, the controller object is held by the static reference and cannot be GCed.',
  'memoryLeak.animationValue': 'Animation value: {0}',
  'memoryLeak.listenerTitle': 'Listener Leak',
  'memoryLeak.listenerSubtitle': 'addListener without removeListener, callback lingers',
  'memoryLeak.listenerDesc': 'Registers a listener on a static ChangeNotifier. Going back intentionally does NOT remove the listener — the callback captures the State via closure, preventing GC of the entire State object.',
  'memoryLeak.listenerFired': 'Callback fired: {0}',
  'memoryLeak.leakedCount': 'Leaked resources: {0}',
  'memoryLeak.leakedListenerCount': 'Leaked listeners: {0}',
  'memoryLeak.startLeak': 'Start Leak',
  'memoryLeak.cleanUp': 'Clean Up',
  'memoryLeak.goBackLeaky': 'Go Back (leak remains)',
  'memoryLeak.fireNotifier': 'Fire Notifier',
  'memoryLeak.leakHint': 'After going back the resource will NOT be released. Check the console output to confirm the leak is still active.',
};
