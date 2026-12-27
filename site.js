(function () {
    const stylePresent = Array.from(document.querySelectorAll('link[rel="stylesheet"]'))
        .some(function (link) { return link.href.endsWith("/style.css"); });
    if (!stylePresent) {
        const stylesheet = document.createElement("link");
        stylesheet.rel = "stylesheet";
        stylesheet.href = "style.css";
        document.head.appendChild(stylesheet);
    }

    window.showLpgMessage = function (message, onClose) {
        const previous = document.getElementById("lpg-message-backdrop");
        if (previous) previous.remove();

        const backdrop = document.createElement("div");
        backdrop.id = "lpg-message-backdrop";
        backdrop.className = "lpg-message-backdrop";
        backdrop.innerHTML =
            '<section class="lpg-message-box" role="dialog" aria-modal="true" aria-labelledby="lpg-message-title">' +
            '<h2 id="lpg-message-title">LPG Connect</h2>' +
            '<p class="lpg-message-text"></p>' +
            '<button type="button" class="lpg-message-button">OK</button>' +
            '</section>';
        backdrop.querySelector(".lpg-message-text").textContent = String(message);

        const previousFocus = document.activeElement;
        const button = backdrop.querySelector(".lpg-message-button");
        function closeMessage() {
            document.removeEventListener("keydown", onKeyDown);
            backdrop.remove();
            if (previousFocus && previousFocus.focus) previousFocus.focus();
            if (onClose) onClose();
        }
        function onKeyDown(event) {
            if (event.key === "Escape" || event.key === "Enter") closeMessage();
        }
        button.addEventListener("click", closeMessage);
        document.addEventListener("keydown", onKeyDown);
        document.body.appendChild(backdrop);
        button.focus();
    };
    window.alert = function (message) { window.showLpgMessage(message); };
    window.showLpgConfirm = function (message, onConfirm) {
        const backdrop = document.createElement("div");
        backdrop.className = "lpg-message-backdrop";
        backdrop.innerHTML =
            '<section class="lpg-message-box" role="dialog" aria-modal="true" aria-labelledby="lpg-message-title">' +
            '<h2 id="lpg-message-title">LPG Connect</h2>' +
            '<p class="lpg-message-text"></p>' +
            '<div class="actions">' +
            '<button type="button" class="lpg-cancel-button">Cancel</button>' +
            '<button type="button" class="lpg-confirm-button">Continue</button>' +
            '</div></section>';
        backdrop.querySelector(".lpg-message-text").textContent = String(message);
        const cancelButton = backdrop.querySelector(".lpg-cancel-button");
        const confirmButton = backdrop.querySelector(".lpg-confirm-button");
        function closeDialog(confirmed) {
            document.removeEventListener("keydown", onKeyDown);
            backdrop.remove();
            if (confirmed && onConfirm) onConfirm();
        }
        function onKeyDown(event) {
            if (event.key === "Escape") closeDialog(false);
            if (event.key === "Enter") closeDialog(document.activeElement === confirmButton);
        }
        cancelButton.addEventListener("click", function () { closeDialog(false); });
        confirmButton.addEventListener("click", function () { closeDialog(true); });
        document.addEventListener("keydown", onKeyDown);
        document.body.appendChild(backdrop);
        cancelButton.focus();
    };
}());
