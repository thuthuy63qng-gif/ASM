/**
 * Xử lý Like / Unlike bằng Ajax (Fetch API) gọi tới /api/like
 * Viết tương thích ES5 để Eclipse JSDT không báo lỗi cú pháp.
 */
function toggleLike(videoId, btnElement, removeCardOnUnlike) {
    if (typeof removeCardOnUnlike === 'undefined') {
        removeCardOnUnlike = false;
    }
    var contextPath = document.body.getAttribute('data-context-path') || '';
    var url = contextPath + '/api/like?id=' + encodeURIComponent(videoId);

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
                cardCol.parentNode.removeChild(cardCol);
            }
            var grid = document.getElementById('favorites-grid');
            if (grid && grid.children.length === 0) {
                window.location.reload();
            }
            showToast(data.message, 'secondary');
            return;
        }
        if (data.liked) {
            btnElement.classList.remove('btn-oe-like');
            btnElement.classList.add('btn-oe-liked');
            btnElement.innerHTML = '<i class="bi bi-heart-fill me-1"></i>Unlike';
        } else {
            btnElement.classList.remove('btn-oe-liked');
            btnElement.classList.add('btn-oe-like');
            btnElement.innerHTML = '<i class="bi bi-hand-thumbs-up me-1"></i>Like';
        }
        showToast(data.message, 'dark');
    }).catch(function (err) {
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
    toastEl.className = 'toast align-items-center text-bg-' + type + ' border-0 show mb-2 shadow';
    toastEl.setAttribute('role', 'alert');
    toastEl.innerHTML =
        '<div class="d-flex">' +
            '<div class="toast-body"></div>' +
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
    var match = rawId.match(/(?:youtube\.com\/watch\?v=|youtu\.be\/|youtube\.com\/embed\/)([A-Za-z0-9_-]{6,20})/);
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
