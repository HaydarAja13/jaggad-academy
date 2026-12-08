<?php

namespace App\Services;

use App\Models\ReferralCode;
use Illuminate\Validation\ValidationException;

/**
 * Memvalidasi kode referral dan menghitung potongannya dari data server.
 * Kode dari browser tidak pernah dipercaya: harga dan kode selalu dibaca
 * ulang di sini. Kode berlaku untuk seluruh isi keranjang, kapan saja.
 */
class ReferralDiscount
{
    /**
     * @param  array<int, int>  $linePrices
     * @return array{code: ReferralCode, amount: int}|null
     */
    public function resolve(?string $code, array $linePrices): ?array
    {
        $code = strtoupper(trim((string) $code));

        if ($code === '') {
            return null;
        }

        $referral = ReferralCode::where('code', $code)->first();

        if (! $referral || ! $referral->is_active) {
            throw ValidationException::withMessages([
                'referral_code' => 'Kode referral tidak ditemukan atau sudah tidak aktif.',
            ]);
        }

        $subtotal = (int) array_sum($linePrices);
        $value = (float) $referral->discount_value;
        $amount = $referral->discount_type === ReferralCode::TYPE_PERCENT
            ? (int) round($subtotal * $value / 100)
            : (int) round($value);

        $amount = max(0, min($amount, $subtotal));

        if ($amount <= 0) {
            throw ValidationException::withMessages([
                'referral_code' => 'Kode referral tidak memberikan potongan untuk pesanan ini.',
            ]);
        }

        return ['code' => $referral, 'amount' => $amount];
    }
}
