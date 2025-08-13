<div>

    <div aria-hidden="true" class="modal fade " id="largeModal" tabindex="-1">
        <div class="modal-dialog modal-lg" role="document">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title" id="exampleModalLabel3">ویرایش اطلاهات {{ $name }}</h5>
                    <button aria-label="بستن" class="btn-close" data-bs-dismiss="modal" type="button"></button>
                </div>
                <form onsubmit="save(event,{{ $id }})">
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
                                        <option value="comments" @if ($role == 'comments') selected @endif>کامنت
                                        </option>
                                    </select>
                                </div>
                            </div>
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

    <div aria-hidden="true" class="modal fade " id="largeModal1" tabindex="-1">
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
    </div>

</div>
<script>
    function edit_moder(id) {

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
        @this.call('edit_moder', id)
            .then((data) => {
                let myModal = new bootstrap.Modal(document.getElementById('largeModal'));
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
