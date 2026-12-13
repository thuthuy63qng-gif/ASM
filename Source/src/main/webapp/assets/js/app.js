/**
 * JavaScript tiện ích cho Online Entertainment:
 * - Like / Unlike qua Fetch API (/api/like)
 * - Toast thông báo, ẩn/hiện mật khẩu, sao chép liên kết, xem trước poster
 * Viết tương thích ES5 để Eclipse JSDT không báo lỗi cú pháp.
 */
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
                cardCol.style.transition = 'opacity 0.2s ease, transform 0.2s ease';
                cardCol.style.opacity = '0';
                cardCol.style.transform = 'scale(0.96)';
                setTimeout(function () {
                    if (cardCol.parentNode) {
                        cardCol.parentNode.removeChild(cardCol);
                    }
                    var grid = document.getElementById('favorites-grid');
                    if (grid && grid.children.length === 0) {
                        window.location.reload();
                    }
                }, 200);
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

    var toastEl = document.createElement('div');
    toastEl.className = 'toast align-items-center text-bg-' + type + ' border-0 show mb-2 shadow-lg rounded-3';
    toastEl.setAttribute('role', 'alert');
    toastEl.innerHTML =
        '<div class="d-flex">' +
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

/**
 * Tự động xem trước Poster YouTube trên trang Admin Video
 */
function updatePosterPreview() {
    var idInput = document.getElementById('videoIdInput');
    var posterInput = document.getElementById('videoPosterInput');
    var previewImg = document.getElementById('posterPreviewImg');
    if (!idInput || !previewImg) {
        return;
    }

    var posterVal = posterInput ? posterInput.value.trim() : '';
    var rawId = idInput.value.trim();
    var match = rawId.match(/(?:youtube\.com\/watch\?v=|youtu\.be\/|youtube\.com\/embed\/|youtube\.com\/shorts\/)([A-Za-z0-9_-]{6,20})/);
    var ytId = match ? match[1] : rawId;

    if (posterVal) {
        previewImg.src = posterVal;
    } else if (ytId) {
        previewImg.src = 'https://img.youtube.com/vi/' + ytId + '/hqdefault.jpg';
    } else {
        previewImg.src = 'https://placehold.co/640x360/f3f4f6/6b7280?text=POSTER+PREVIEW';
    }
}

document.addEventListener('DOMContentLoaded', function () {
    var iframes = document.querySelectorAll('iframe.oe-yt-iframe');
    for (var i = 0; i < iframes.length; i++) {
        iframes[i].setAttribute('allow', 'accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture');
        iframes[i].setAttribute('allowfullscreen', 'allowfullscreen');
    }
});
