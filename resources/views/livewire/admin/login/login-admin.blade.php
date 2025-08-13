<form  class="mb-3"  method="POST" onsubmit="login(event)">
    <div class="mb-3">
        <label class="form-label" for="email">ایمیل </label>
        <input autofocus class="form-control"  name="email" wire:model="email" placeholder="ایمیل  خود را وارد کنید"
            type="text" />
    </div>
    <div class="mb-3 form-password-toggle">
        <div class="d-flex justify-content-between">
            <label class="form-label" for="password">رمز عبور</label>

        </div>
        <div class="input-group input-group-merge">
            <input aria-describedby="password" class="form-control"  name="pass"
                placeholder="············" type="password"  wire:model="pass" />
            <span class="input-group-text cursor-pointer">
                <i class="ti ti-eye-off"></i>
            </span>
        </div>

    </div>

    <div wire:ignore>
        <div class="g-recaptcha" data-sitekey="6LcEKgUrAAAAAOjAgY_-sYFRzf2yuooTVDoCmZl9"
            data-callback="verifyRecaptcha"></div>
        <br />
    </div>

    <button class="btn btn-primary d-grid w-100" type="submit">ورود</button>
</form>


<script>
    function verifyRecaptcha(response) {
        @this.set('gRecaptchaResponse', response);
    }

    toastr.options = {
        "closeButton": true,
        "progressBar": true,
    };

    const validRegex = /^\b[A-Z0-9._%-]+@[A-Z0-9.-]+\.[A-Z]{2,4}\b$/i;


    function login(e) {
        e.preventDefault()
        if (click) {

            setTimeout(function() {
                const email = document.querySelector('input[name=email]').value;
                const pass = document.querySelector('input[name=pass]').value;
                if (email.trim().length < 1) {
                    toastr.error('تکمیل گزینه ایمیل الزامی است', 'خطا');
                } else if (!validRegex.test(email)) {
                    toastr.error('گزینه ایمیل باید یک آدرس ایمیل صحیح باشد', 'خطا');
                } else if (pass.trim().length < 1) {
                    toastr.error('تکمیل گزینه رمز عبور الزامی است', 'خطا');
                } else if (checkPasswordStrength(pass.trim())) {
                    toastr.error(`
✓ طول رمز عبور باید حداقل ۸ کاراکتر باشد
<br>
✓ شامل حداقل یک حرف بزرگ انگلیسی (مثل A, B, C) باشد
<br>

✓ شامل حداقل یک حرف کوچک انگلیسی (مثل a, b, c) باشد
<br>

✓ شامل حداقل یک عدد (مثل 1, 2, 3) باشد
<br>

✓ شامل حداقل یک کاراکتر خاص (مثل !@#$%^&*) باشد
                        `, 'خطا');
                } else {
                    @this.call('login')
                        .then(() => {


                            grecaptcha.reset();


                        })
                        .catch(() => {
                            grecaptcha.reset();


                        });
                }

            }, timesend);
        }
    }


</script>
