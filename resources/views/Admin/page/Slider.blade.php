@extends('admin.layout.app')

@section('body')
<div class="content-wrapper">
        <!-- Content -->

@livewire('admin.page.slider')
        <div class="container-xxl flex-grow-1 container-p-y">

          <div class="card">
            <div class="card-header border-bottom">
              <h5 class="card-title mb-3">فیلتر جستجو</h5>
              <div class="d-flex justify-content-between align-items-center row pb-2 gap-3 gap-md-0 mt-3">
                <div class="col-md-4 user_role"></div>
                <div class="col-md-4 user_plan"></div>
                <div class="col-md-4 user_status"></div>
              </div>
            </div>
            <div class="card-datatable table-responsive">
              <table class="datatables-slider table">
                <thead class="border-top">
                <tr>
                  <th></th>
                  <th>عنوان</th>
                  <th>وضعیت</th>
                  <th>عملیات</th>
                </tr>
                </thead>

              </table>
            </div>

          </div>
        </div>
        <!-- / Content -->
        <!-- Footer -->

        <!-- / Footer -->
        <div class="content-backdrop fade"></div>
      </div>
@endsection

@section('js')
    <script src="{{ asset('Admin/assets/js/data/Slider.js') }}"></script>
@endsection
