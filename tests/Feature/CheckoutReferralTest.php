<?php

namespace Tests\Feature;

use App\Models\PaymentMethod;
use App\Models\Product;
use App\Models\ReferralCode;
use App\Models\Transaction;
use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Http\UploadedFile;
use Illuminate\Support\Facades\Mail;
use Illuminate\Support\Facades\Storage;
use Tests\TestCase;

class CheckoutReferralTest extends TestCase
{
    use RefreshDatabase;

    public function test_full_referral_code_grants_the_product_for_free_without_payment_or_proof(): void
    {
        Mail::fake();
        Storage::fake('local');

        $customer = User::factory()->create();
        $product = Product::create(['name' => 'Ebook Gratis', 'price' => 249000, 'status' => 'published']);

        ReferralCode::create([
            'name' => 'Peserta Training',
            'code' => 'TRAINING100',
            'discount_type' => ReferralCode::TYPE_PERCENT,
            'discount_value' => 100,
            'is_active' => true,
        ]);

        $this->actingAs($customer)->post(route('checkout.process'), [
            'phone' => '081234567890',
            'cart' => [['id' => $product->id]],
            'referral_code' => 'training100',
        ])->assertSessionHasNoErrors();

        $transaction = Transaction::with('items')->firstOrFail();

        $this->assertSame('success', $transaction->status);
        $this->assertSame('TRAINING100', $transaction->referral_code);
        $this->assertEquals(249000, $transaction->discount_amount);
        $this->assertEquals(0, $transaction->total_amount);
        $this->assertEquals(249000, $transaction->items->first()->price);
        $this->assertDatabaseCount('payments', 0);
        $this->assertTrue($customer->fresh()->products->contains($product));
    }

    public function test_inactive_referral_code_is_rejected(): void
    {
        $customer = User::factory()->create();
        $product = Product::create(['name' => 'Ebook Gratis', 'price' => 249000, 'status' => 'published']);

        ReferralCode::create([
            'name' => 'Kode Lama',
            'code' => 'NONAKTIF',
            'discount_type' => ReferralCode::TYPE_PERCENT,
            'discount_value' => 100,
            'is_active' => false,
        ]);

        $this->actingAs($customer)->post(route('checkout.process'), [
            'phone' => '081234567890',
            'cart' => [['id' => $product->id]],
            'referral_code' => 'NONAKTIF',
        ])->assertSessionHasErrors('referral_code');

        $this->assertDatabaseCount('transactions', 0);
    }

    public function test_referral_preview_returns_the_server_computed_discount(): void
    {
        $product = Product::create(['name' => 'Ebook Gratis', 'price' => 249000, 'status' => 'published']);

        ReferralCode::create([
            'name' => 'Peserta Training',
            'code' => 'TRAINING100',
            'discount_type' => ReferralCode::TYPE_PERCENT,
            'discount_value' => 100,
            'is_active' => true,
        ]);

        $this->postJson(route('checkout.referral'), [
            'referral_code' => 'TRAINING100',
            'cart' => [['id' => $product->id]],
        ])->assertOk()->assertJson([
            'valid' => true,
            'code' => 'TRAINING100',
            'discount_amount' => 249000,
            'subtotal' => 249000,
            'total' => 0,
        ]);
    }

    public function test_partial_referral_discount_reduces_the_manual_payment_amount(): void
    {
        Mail::fake();
        Storage::fake('local');

        $customer = User::factory()->create();
        $product = Product::create(['name' => 'Ebook Diskon', 'price' => 200000, 'status' => 'published']);
        $method = PaymentMethod::create([
            'type' => PaymentMethod::TYPE_BANK_TRANSFER,
            'bank_name' => 'BCA',
            'account_name' => 'JAGGAD ACADEMY',
            'account_number' => '1234567890',
            'status' => true,
        ]);

        ReferralCode::create([
            'name' => 'Alumni Training',
            'code' => 'ALUMNI50',
            'discount_type' => ReferralCode::TYPE_PERCENT,
            'discount_value' => 50,
            'is_active' => true,
        ]);

        $this->actingAs($customer)->post(route('checkout.process'), [
            'phone' => '081234567890',
            'payment_method_id' => $method->id,
            'cart' => [['id' => $product->id]],
            'referral_code' => 'ALUMNI50',
            'proof' => UploadedFile::fake()->image('bukti.png', 900, 600),
        ])->assertSessionHasNoErrors();

        $transaction = Transaction::with('payment')->firstOrFail();

        $this->assertSame('pending', $transaction->status);
        $this->assertEquals(100000, $transaction->discount_amount);
        $this->assertEquals(100000, $transaction->total_amount);
        $this->assertEquals(100000, $transaction->payment->amount);
    }
}
