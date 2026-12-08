<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\ReferralCode;
use Illuminate\Http\Request;
use Illuminate\Validation\Rule;
use Illuminate\Validation\ValidationException;
use Inertia\Inertia;

class AdminReferralCodeController extends Controller
{
    public function index()
    {
        return Inertia::render('Admin/AdminReferralCodes', [
            'referralCodes' => ReferralCode::latest()->get(),
        ]);
    }

    public function store(Request $request)
    {
        $data = $this->validateCode($request);

        ReferralCode::create($data + ['is_active' => true]);

        return back()->with('success', 'Kode referral berhasil ditambahkan.');
    }

    public function update(Request $request, ReferralCode $referralCode)
    {
        $referralCode->update($this->validateCode($request, $referralCode));

        return back()->with('success', 'Kode referral berhasil diperbarui.');
    }

    public function toggle(ReferralCode $referralCode)
    {
        $referralCode->update(['is_active' => ! $referralCode->is_active]);

        return back()->with('success', 'Status kode referral berhasil diubah.');
    }

    public function destroy(ReferralCode $referralCode)
    {
        $referralCode->delete();

        return back()->with('success', 'Kode referral berhasil dihapus.');
    }

    private function validateCode(Request $request, ?ReferralCode $referralCode = null): array
    {
        $request->merge([
            'code' => strtoupper(trim((string) $request->input('code'))),
        ]);

        $data = $request->validate([
            'name' => 'required|string|max:100',
            'code' => [
                'required',
                'string',
                'max:40',
                'regex:/^[A-Z0-9_-]+$/',
                Rule::unique('referral_codes', 'code')->ignore($referralCode?->id),
            ],
            'discount_type' => ['required', Rule::in([ReferralCode::TYPE_FIXED, ReferralCode::TYPE_PERCENT])],
            'discount_value' => 'required|numeric|min:1',
        ], [
            'name.required' => 'Nama referral wajib diisi.',
            'code.required' => 'Kode referral wajib diisi.',
            'code.regex' => 'Kode hanya boleh berisi huruf, angka, tanda minus, dan garis bawah.',
            'code.unique' => 'Kode referral ini sudah dipakai.',
            'discount_value.required' => 'Jumlah potongan wajib diisi.',
            'discount_value.min' => 'Jumlah potongan minimal 1.',
        ]);

        $data['discount_value'] = round((float) $data['discount_value'], 2);

        if ($data['discount_type'] === ReferralCode::TYPE_PERCENT && $data['discount_value'] > 100) {
            throw ValidationException::withMessages([
                'discount_value' => 'Potongan persen maksimal 100%.',
            ]);
        }

        if ($data['discount_type'] === ReferralCode::TYPE_FIXED && $data['discount_value'] > 100000000) {
            throw ValidationException::withMessages([
                'discount_value' => 'Potongan nominal maksimal Rp 100.000.000.',
            ]);
        }

        return $data;
    }
}
