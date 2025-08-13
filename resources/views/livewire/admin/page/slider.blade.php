<div>

    <div aria-hidden="true" class="modal fade " id="largeModal" tabindex="-1" wire:ignore.self>
        <div class="modal-dialog modal-lg" role="document">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title" id="exampleModalLabel3">ویرایش اطلاهات {{ $title }}</h5>
                    <button aria-label="بستن" class="btn-close" data-bs-dismiss="modal" type="button"></button>
                </div>
                <div class="onboarding-media">
                    <div class="mx-2">
                        {{-- <img alt="girl-with-laptop-light" class="img-fluid" data-app-dark-img="{{ $image }}"
                            data-app-light-img="{{ $image }}" src="{{ $image }}" width="335"
                            style="margin: auto;display: block;"> --}}
                    </div>
                </div>
                <form onsubmit="save(event,{{ $id }})">
                    <div class="modal-body">
                        <div class="row">
                            <div class="col mb-3">
                                <label class="form-label" for="nameLarge">عنوان </label>
                                <input class="form-control" id="nameLarge" placeholder="عنوان را وارد کنید"
                                    type="text" wire:model="title" />
                            </div>
                        </div>

                        <div class="row">
                            <div class="col mb-3">
                                <label class="form-label" for="emailLarge">لینک </label>
                                <input class="form-control" placeholder="لینک را وارد کنید" type="text"
                                    wire:model="link" />
                            </div>
                        </div>

                        <div class="row g-2 mb-2">

                            <div class="col mb-0">
                                <label class="form-label" for="emailLarge">متن دگمه لینک </label>
                                <input class="form-control" placeholder="متن دکمه را وارد کنید" type="text"
                                    wire:model="text_link" />
                            </div>

                            <div class="col mb-0">
                                <div class="mt-2 mb-3">
                                    <label class="form-label" for="largeSelect">وضعیت</label>
                                    <select class="form-select" id="largeSelect" wire:model="show">
                                        <option value="moder" @if ($show == 'moder') selected @endif>نمایش
                                        </option>
                                        <option value="editir" @if ($show == 'editir') selected @endif>پنهان
                                        </option>

                                    </select>
                                </div>
                            </div>

                        </div>
                        <div class="row">
                            <div class="col-12">
                                <label class="form-label" for="collapsible-address">متن</label>
                                <textarea class="form-control" id="collapsible-address" name="collapsible-address" placeholder="متن را وارد کنید"
                                    rows="7" wire:model="text"></textarea>

                            </div>
                        </div>
                        <div class="input-group mt-3">
                            <label class="input-group-text" for="inputGroupFile01">عکس</label>
                            <input class="form-control" id="inputGroupFile01" type="file" wire:model="image">
                        </div>

                    </div>
                    <div class="modal-footer">
                        <button class="btn btn-label-secondary" data-bs-dismiss="modal" type="button"> بستن</button>
                        <button class="btn btn-primary" type="submit">ذخیره</button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    {{-- <div aria-hidden="true" class="modal fade " id="largeModal1" tabindex="-1">
        <div class="modal-dialog modal-lg" role="document">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title" id="exampleModalLabel3">افرودن مدیر جدید</h5>
                    <button aria-label="بستن" class="btn-close" data-bs-dismiss="modal" type="button"></button>
                </div>
                <form onsubmit="creat(event)">
                    <div class="modal-body">
                        <div class="row">
                            <div class="col mb-3">
                                <label class="form-label" for="nameLarge">شماره</label>
                                <input class="form-control" id="nameLarge" placeholder="شماره را وارد کنید"
                                    type="text" wire:model="phone" />
                            </div>
                        </div>

                        <div class="row g-2 mb-2">
                            <div class="col mb-0">
                                <label class="form-label" for="emailLarge">نام </label>
                                <input class="form-control" placeholder="نام را وارد کنید" type="text"
                                    wire:model="name" />
                            </div>
                            <div class="col mb-0">
                                <div class="form-password-toggle">
                                    <label class="form-label" for="basic-default-password32">کلمه عبور</label>
                                    <div class="input-group input-group-merge">
                                        <input aria-describedby="basic-default-password" class="form-control"
                                            id="basic-default-password32" placeholder="············" type="password"
                                            wire:model="pass" />
                                        <span class="input-group-text cursor-pointer" id="basic-default-password">
                                            <i class="ti ti-eye-off"></i>
                                        </span>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <div class="row g-2">
                            <div class="col mb-0">
                                <label class="form-label" for="emailLarge">ایمیل</label>
                                <input class="form-control" placeholder="xxxx@xxx.xx" type="text"
                                    wire:model="email" />
                            </div>
                            <div class="col mb-0">
                                <div class="mt-2 mb-3">
                                    <label class="form-label" for="largeSelect">انتخابگر بزرگ</label>
                                    <select class="form-select" id="largeSelect" wire:model="role">
                                        <option value="moder" @if ($role == 'moder') selected @endif>مدیر
                                        </option>
                                        <option value="editir" @if ($role == 'editir') selected @endif>ادیتور
                                        </option>
                                        <option value="uploader" @if ($role == 'uploader') selected @endif>
                                            اپلودر</option>
                                        <option value="comments" @if ($role == 'comments') selected @endif>
                                            کامنت
                                        </option>
                                    </select>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button class="btn btn-label-secondary" data-bs-dismiss="modal" type="button"> بستن</button>
                        <button class="btn btn-primary" type="submit">ذخیره</button>
                        <button class="btn btn-primary" type="button" onclick="reset()">ریست کامل</button>
                    </div>
                </form>
            </div>
        </div>
    </div> --}}

</div>
<script>
    function edit(id) {

        @this.call('update_val', id)
            .then(() => {
                let myModal = new bootstrap.Modal(document.getElementById('largeModal'));
                myModal.show();
            })
            .catch(() => {

            });

    }

    function save(e, id) {

        e.preventDefault()
        @this.call('edit', id)
            .then((data) => {
                let myModal = new bootstrap.Modal(document.getElementById('largeModal'));
                console.log(data);

                if (data != 7) {
                    $('.modal-backdrop').remove()
                    myModal.show();
                } else {
                    $('.modal-backdrop').remove()
                    myModal.hide();
                    $('.datatables-users').DataTable().ajax.reload(null, false);
                }
            })
            .catch(() => {

            });

    }


    function creat(e) {
        e.preventDefault()
        @this.call('creat')
            .then((data) => {
                let myModal = new bootstrap.Modal(document.getElementById('largeModal1'));
                if (data != 7) {
                    $('.modal-backdrop').remove()
                    myModal.show();
                } else {
                    $('.modal-backdrop').remove()
                    myModal.hide();
                    $('.datatables-users').DataTable().ajax.reload(null, false);
                }
            })
            .catch(() => {

            });

    }

    function reset() {
        @this.call('res')
            .then((data) => {
                let myModal = new bootstrap.Modal(document.getElementById('largeModal1'));

                $('.modal-backdrop').remove()
                myModal.show();

            })
            .catch(() => {

            });

    }
</script>
