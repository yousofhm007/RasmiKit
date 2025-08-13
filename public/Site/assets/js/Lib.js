// const liburl = window.location.origin + '/';
const liburl = window.location.origin;

let timeOut;
const timesend = 1000;
let click = true;
const page_count = 3;
const count_page_next_prev = 2;

function load(load = 1) {
    const loadingSpinner = document.getElementById('loadingSpinner');

    if (load == 1) {
        click = false;
        loadingSpinner.style.visibility = 'visible';
    } else {
        click = true;
        loadingSpinner.style.visibility = 'hidden';
    }
}


function ChangeUrl(url, title = 'null') {
    if (typeof history.pushState != "undefined") {
        var obj = { Title: title, Url: url };
        history.pushState(obj, obj.Title, obj.Url);
    }
};

function checkPasswordStrength(password) {
    let strength = 0;

    if (password.length >= 8) strength += 1;
    if (password.length >= 12) strength += 1;
    if (/[A-Z]/.test(password)) strength += 1;
    if (/[a-z]/.test(password)) strength += 1;
    if (/\d/.test(password)) strength += 1;
    if (/[^A-Za-z0-9]/.test(password)) strength += 1;

    if (strength < 3) {
        return true;
    } else if (strength < 5) {
        return true;
    } else if (strength < 6) {
        return false;
    } else {
        return false;
    }
}

function eye_show(e) {
    const clickedButton = e.target; // پیدا کردن دکمه کلیک‌شده
    const parentInput = clickedButton.closest('div').querySelector('input'); //

    if (clickedButton.classList.contains('fa-eye')) {
        parentInput.type = 'text';
        clickedButton.classList.remove('fa-eye')
        clickedButton.classList.add('fa-eye-low-vision')
    } else {
        clickedButton.classList.add('fa-eye')
        parentInput.type = 'password';
        clickedButton.classList.remove('fa-eye-low-vision')
    }
}


// document.getElementById('shareButton').addEventListener('click', async () => navigator.share ? await navigator.share({ title: document.querySelector('.details__title').innerHTML, url: window.location.href }).catch(err => { }) : {});


function url_link() {
    const e = document.getElementById('url_season')
    var value = e.value;
    location.href = value

}


function URL_get(url, target = '_blank') {
    window.open(url, target);
}
