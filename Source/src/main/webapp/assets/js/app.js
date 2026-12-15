/**
 * JavaScript tien ich cho Online Entertainment:
 * - Chuyen doi giao dien Dark / Light (luu localStorage)
 * - Like / Unlike qua Fetch API (/api/like)
 * - Theater Mode, Video Preview Modal, Custom Delete Confirm Modal
 * - Toast thong bao, an/hien mat khau, sao chep lien ket, xem truoc poster
 * Viet tuong thich ES5 de Eclipse JSDT khong bao loi cu phap.
 */
function getCurrentTheme() {
    return document.documentElement.getAttribute('data-theme') || 'dark';
}

function applyTheme(theme) {
    var safeTheme = theme === 'light' ? 'light' : 'dark';
    document.documentElement.setAttribute('data-theme', safeTheme);
    document.documentElement.setAttribute('data-bs-theme', safeTheme);
    try {
        localStorage.setItem('oe-theme', safeTheme);
    } catch (e) {
        /* ignore storage error */
    }
    var icons = document.querySelectorAll('.oe-theme-icon');
    for (var i = 0; i < icons.length; i++) {
        if (safeTheme === 'dark') {
            icons[i].className = 'bi bi-sun-fill oe-theme-icon';
        } else {
            icons[i].className = 'bi bi-moon-stars-fill oe-theme-icon';
        }
    }
    if (typeof window.onOeThemeChange === 'function') {
        window.onOeThemeChange(safeTheme);
    }
}

function toggleTheme() {
    var nextTheme = getCurrentTheme() === 'dark' ? 'light' : 'dark';
    applyTheme(nextTheme);
}

function toggleLike(videoId, btnElement, removeCardOnUnlike) {
    if (typeof removeCardOnUnlike === 'undefined') {
        removeCardOnUnlike = false;
    }
    var contextPath = document.body.getAttribute('data-context-path') || '';
    var url = contextPath + '/api/like?id=' + encodeURIComponent(videoId);

    if (btnElement) {
        btnElement.disabled = true;
    }

    fetch(url, {
        method: 'POST',
        headers: {
            'X-Requested-With': 'XMLHttpRequest'
        }
    }).then(function (res) {
        return res.json().then(function (data) {
            return { status: res.status, ok: res.ok, data: data };
        });
    }).then(function (result) {
        var data = result.data;
        if (btnElement) {
            btnElement.disabled = false;
        }
        if (result.status === 401 && data.loginUrl) {
            window.location.href = data.loginUrl + '?message=required';
            return;
        }
        if (!result.ok || !data.success) {
            showToast(data.message || 'Có lỗi xảy ra!', 'danger');
            return;
        }
        if (removeCardOnUnlike && !data.liked) {
            var cardCol = btnElement.closest('.favorite-card-col');
            if (cardCol) {
                cardCol.style.transition = 'opacity 0.22s ease, transform 0.22s ease';
                cardCol.style.opacity = '0';
                cardCol.style.transform = 'scale(0.95)';
                setTimeout(function () {
                    if (cardCol.parentNode) {
                        cardCol.parentNode.removeChild(cardCol);
                    }
                    var grid = document.getElementById('favorites-grid');
                    if (grid && grid.children.length === 0) {
                        window.location.reload();
                    }
                }, 220);
            }
            showToast(data.message, 'secondary');
            return;
        }
        var buttons = document.querySelectorAll('[data-video-id="' + videoId + '"]');
        if (buttons.length === 0 && btnElement) {
            buttons = [btnElement];
        }
        for (var i = 0; i < buttons.length; i++) {
            var b = buttons[i];
            if (data.liked) {
                b.classList.remove('btn-oe-like');
                b.classList.add('btn-oe-liked');
                b.innerHTML = '<i class="bi bi-heart-fill me-1"></i>Unlike';
            } else {
                b.classList.remove('btn-oe-liked');
                b.classList.add('btn-oe-like');
                b.innerHTML = '<i class="bi bi-hand-thumbs-up me-1"></i>Like';
            }
        }
        var countEl = document.getElementById('detailFavoriteCount');
        if (countEl && typeof data.favoriteCount !== 'undefined') {
            countEl.textContent = data.favoriteCount;
        }
        showToast(data.message, 'dark');
    }).catch(function (err) {
        if (btnElement) {
            btnElement.disabled = false;
        }
        if (window.console && console.error) {
            console.error(err);
        }
        showToast('Không thể kết nối máy chủ!', 'danger');
    });
}

function showToast(message, type) {
    if (typeof type === 'undefined') {
        type = 'dark';
    }
    var container = document.getElementById('oe-toast-container');
    if (!container) {
        return;
    }

    var iconClass = 'bi-check-circle-fill text-success';
    if (type === 'danger') {
        iconClass = 'bi-exclamation-triangle-fill text-danger';
    } else if (type === 'secondary') {
        iconClass = 'bi-info-circle-fill text-info';
    }

    var toastEl = document.createElement('div');
    toastEl.className = 'toast align-items-center text-bg-dark border border-secondary border-opacity-25 show mb-2 shadow-lg rounded-3';
    toastEl.setAttribute('role', 'alert');
    toastEl.innerHTML =
        '<div class="d-flex align-items-center">' +
            '<i class="bi ' + iconClass + ' ms-3"></i>' +
            '<div class="toast-body fw-medium"></div>' +
            '<button type="button" class="btn-close btn-close-white me-2 m-auto" onclick="this.closest(\'.toast\').remove()"></button>' +
        '</div>';
    toastEl.querySelector('.toast-body').textContent = message;
    container.appendChild(toastEl);

    setTimeout(function () {
        if (toastEl && toastEl.parentNode) {
            toastEl.parentNode.removeChild(toastEl);
        }
    }, 2800);
}

function togglePasswordInput(btnElement) {
    var group = btnElement.closest('.input-group');
    if (!group) {
        return;
    }
    var input = group.querySelector('input');
    var icon = btnElement.querySelector('i');
    if (!input) {
        return;
    }
    if (input.type === 'password') {
        input.type = 'text';
        if (icon) {
            icon.className = 'bi bi-eye-slash';
        }
    } else {
        input.type = 'password';
        if (icon) {
            icon.className = 'bi bi-eye';
        }
    }
}

function fillSampleAccount(username, password) {
    var userInput = document.getElementById('loginUsername');
    var passInput = document.getElementById('loginPassword');
    if (userInput) {
        userInput.value = username;
    }
    if (passInput) {
        passInput.value = password;
    }
    showToast('Đã điền tài khoản mẫu: ' + username, 'dark');
}

function copyCurrentLink() {
    if (navigator.clipboard && navigator.clipboard.writeText) {
        navigator.clipboard.writeText(window.location.href).then(function () {
            showToast('Đã sao chép liên kết video!', 'dark');
        });
    } else {
        showToast('Trình duyệt không hỗ trợ sao chép nhanh.', 'secondary');
    }
}

function toggleTheaterMode(btnElement) {
    var row = document.getElementById('oeDetailTheaterRow');
    if (!row) {
        return;
    }
    var isActive = row.classList.toggle('oe-theater-active');
    if (btnElement) {
        if (isActive) {
            btnElement.innerHTML = '<i class="bi bi-fullscreen-exit me-1"></i>Thu gọn';
            btnElement.classList.add('active');
        } else {
            btnElement.innerHTML = '<i class="bi bi-aspect-ratio me-1"></i>Chế độ rạp';
            btnElement.classList.remove('active');
        }
    }
}

function extractYoutubeIdClient(raw) {
    if (!raw) {
        return '';
    }
    var trimmed = raw.trim();
    var match = trimmed.match(/(?:youtube\.com\/watch\?v=|youtu\.be\/|youtube\.com\/embed\/|youtube\.com\/shorts\/)([A-Za-z0-9_-]{6,20})/);
    if (match) {
        return match[1];
    }
    if (/^[A-Za-z0-9_-]{6,20}$/.test(trimmed)) {
        return trimmed;
    }
    return '';
}

function updatePosterPreview() {
    var idInput = document.getElementById('videoIdInput');
    var posterInput = document.getElementById('videoPosterInput');
    var previewImg = document.getElementById('posterPreviewImg');
    var previewBtn = document.getElementById('previewVideoBtn');
    if (!idInput || !previewImg) {
        return;
    }

    var posterVal = posterInput ? posterInput.value.trim() : '';
    var ytId = extractYoutubeIdClient(idInput.value);

    if (posterVal) {
        previewImg.src = posterVal;
    } else if (ytId) {
        previewImg.src = 'https://img.youtube.com/vi/' + ytId + '/hqdefault.jpg';
    } else {
        previewImg.src = 'https://placehold.co/640x360/0f172a/94a3b8?text=POSTER+PREVIEW';
    }

    if (previewBtn) {
        previewBtn.disabled = !ytId;
    }
}

function openVideoPreviewModal() {
    var idInput = document.getElementById('videoIdInput');
    var modalEl = document.getElementById('oeVideoPreviewModal');
    var iframeEl = document.getElementById('oePreviewIframe');
    if (!idInput || !modalEl || !iframeEl || typeof bootstrap === 'undefined') {
        return;
    }
    var ytId = extractYoutubeIdClient(idInput.value);
    if (!ytId) {
        showToast('Vui lòng nhập YouTube ID hợp lệ để xem thử!', 'danger');
        return;
    }
    iframeEl.src = 'https://www.youtube.com/embed/' + encodeURIComponent(ytId) + '?rel=0&autoplay=1';
    var modal = bootstrap.Modal.getOrCreateInstance(modalEl);
    modal.show();
}

var pendingDeleteForm = null;

function openConfirmDeleteModal(btnEl, itemLabel) {
    if (!btnEl) {
        return false;
    }
    var form = btnEl.closest('form');
    var modalEl = document.getElementById('oeConfirmDeleteModal');
    var targetLabel = document.getElementById('oeConfirmDeleteTarget');
    if (!form || !modalEl || typeof bootstrap === 'undefined') {
        return confirm('Bạn chắc chắn muốn xóa ' + (itemLabel || 'mục này') + '?');
    }
    pendingDeleteForm = form;
    if (targetLabel) {
        targetLabel.textContent = itemLabel || 'mục đã chọn';
    }
    var modal = bootstrap.Modal.getOrCreateInstance(modalEl);
    modal.show();
    return false;
}

function confirmPendingDelete() {
    if (!pendingDeleteForm) {
        return;
    }
    var hiddenAction = pendingDeleteForm.querySelector('input[name="oeForcedAction"]');
    if (!hiddenAction) {
        hiddenAction = document.createElement('input');
        hiddenAction.type = 'hidden';
        hiddenAction.name = 'action';
        hiddenAction.value = 'delete';
        pendingDeleteForm.appendChild(hiddenAction);
    }
    pendingDeleteForm.submit();
}

function filterAdminRows(btnEl, attrName, filterValue, tableBodyId) {
    var tbody = document.getElementById(tableBodyId);
    if (!tbody) {
        return;
    }
    var group = btnEl.parentNode;
    if (group) {
        var btns = group.querySelectorAll('button');
        for (var i = 0; i < btns.length; i++) {
            btns[i].classList.remove('active');
        }
        btnEl.classList.add('active');
    }
    var rows = tbody.querySelectorAll('tr[data-' + attrName + ']');
    for (var j = 0; j < rows.length; j++) {
        var rowVal = rows[j].getAttribute('data-' + attrName);
        if (filterValue === 'all' || rowVal === filterValue) {
            rows[j].style.display = '';
        } else {
            rows[j].style.display = 'none';
        }
    }
}

document.addEventListener('DOMContentLoaded', function () {
    applyTheme(getCurrentTheme());

    var iframes = document.querySelectorAll('iframe.oe-yt-iframe');
    for (var i = 0; i < iframes.length; i++) {
        iframes[i].setAttribute('allow', 'accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture');
        iframes[i].setAttribute('allowfullscreen', 'allowfullscreen');
        iframes[i].setAttribute('referrerpolicy', 'strict-origin-when-cross-origin');
    }

    var previewModalEl = document.getElementById('oeVideoPreviewModal');
    if (previewModalEl) {
        previewModalEl.addEventListener('hidden.bs.modal', function () {
            var iframeEl = document.getElementById('oePreviewIframe');
            if (iframeEl) {
                iframeEl.src = '';
            }
        });
    }

    updatePosterPreview();
});
