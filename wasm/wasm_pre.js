var stdinState = { buffer: '', pos: 0 };

var Module = {
  noInitialRun: true,
  print: function(text) {
    var el = document.getElementById('output');
    if (el) {
      var span = document.createElement('div');
      span.textContent = text;
      el.appendChild(span);
    }
  },
  printErr: function(text) {
    var el = document.getElementById('output');
    if (el) {
      var span = document.createElement('div');
      if (text.indexOf('FATAL:') === 0 || text.indexOf('Error:') === 0) {
        span.className = 'error';
      }
      span.textContent = text;
      el.appendChild(span);
    }
  },
  preRun: [
    function() {
      if (typeof FS !== 'undefined') {
        try { FS.symlink('/dev/urandom', '/dev/random'); } catch(e) {}
      }
    },
    function() {
      if (typeof FS !== 'undefined') {
        FS.init(
          function() {
            if (stdinState.pos < stdinState.buffer.length) {
              return stdinState.buffer.charCodeAt(stdinState.pos++);
            }
            return null;
          },
          null,
          null
        );
      }
    }
  ],
  onRuntimeInitialized: function() {
    var loading = document.getElementById('loading');
    if (loading) loading.classList.add('hidden');
    window.setActiveTab('split');
    var splitBtn = document.getElementById('split-btn');
    var combineBtn = document.getElementById('combine-btn');
    if (splitBtn) splitBtn.disabled = false;
    if (combineBtn) combineBtn.disabled = false;
    var origCallMain = Module.callMain;
    Module.callMain = function(args) {
      Module._ssss_reset_getopt();
      return origCallMain.apply(this, arguments);
    };
  }
};
