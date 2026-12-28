pragma Singleton

import Quickshell
import Quickshell.Io
import Quickshell.Services.Pam

Singleton {
    id: root
    property bool locked
    property string error: ""

    function lock() {
        root.locked = true;
    }

    function tryUnlock(password: string) {
        if (password.trim() === "")
            return;

        pam.password = password;
        pam.start();
    }

    PamContext {
        id: pam
        property string password: ""

        configDirectory: Quickshell.shellDir + "/services/lock_screen/pam"
        config: "lock"

        onPamMessage: {
            if (responseRequired)
                pam.respond(pam.password);
        }

        onCompleted: result => {
            pam.password = "";
            if (result === PamResult.Success) {
                root.locked = false;
                root.error = "";
            } else
                root.error = "Wrong password";
        }
        onError: error => {
            root.error = `PAM error: ${error}`;
        }
    }

    PersistentProperties {
        id: startupLock
        reloadableId: "lockScreenStartup"
        property bool handled: false

        onLoaded: {
            if (startupLock.handled)
                return;

            startupLock.handled = true;
            if (Quickshell.env("QS_LOCK_ON_START") == 1)
                root.lock();
        }
    }
    onLockedChanged: Quickshell.watchFiles = !root.locked

    IpcHandler {
        target: "lock-screen"
        function lock() {
            root.lock();
        }
    }
}
