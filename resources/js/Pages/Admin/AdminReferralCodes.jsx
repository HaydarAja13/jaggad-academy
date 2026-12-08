import { useEffect, useState } from 'react';
import { Head, router, useForm } from '@inertiajs/react';
import { Pencil, Plus, Search, Tag, Trash2, X } from 'lucide-react';
import { formatCurrency } from '../../Utils/helpers';
import AdminLayout from '../../Layouts/AdminLayout';
import toast from 'react-hot-toast';
import './Admin.css';

const suggestCode = value => value
    .toUpperCase()
    .replace(/[^A-Z0-9]+/g, '-')
    .replace(/^-+|-+$/g, '')
    .slice(0, 40);

const formatDiscount = item => (
    item.discount_type === 'percent'
        ? `${Number(item.discount_value).toLocaleString('id-ID')}%`
        : formatCurrency(Number(item.discount_value))
);

export default function AdminReferralCodes({ referralCodes = [] }) {
    const [search, setSearch] = useState('');
    const [isModalOpen, setIsModalOpen] = useState(false);
    const [editingItem, setEditingItem] = useState(null);
    const [deleteConfirm, setDeleteConfirm] = useState(null);
    const [codeTouched, setCodeTouched] = useState(false);

    const { data: form, setData: setForm, post, put, processing, reset, errors, clearErrors } = useForm({
        name: '',
        code: '',
        discount_type: 'fixed',
        discount_value: '',
    });

    const items = referralCodes.map(item => ({
        id: item.id,
        name: item.name,
        code: item.code,
        discount_type: item.discount_type,
        discount_value: Number(item.discount_value),
        is_active: Boolean(item.is_active),
    }));
    const query = search.trim().toLowerCase();
    const filtered = items.filter(item => [item.name, item.code].some(value => value.toLowerCase().includes(query)));
    const activeCount = items.filter(item => item.is_active).length;

    useEffect(() => {
        if (!isModalOpen && !deleteConfirm) return undefined;

        const previousOverflow = document.body.style.overflow;
        const closeOnEscape = event => {
            if (event.key !== 'Escape') return;
            setIsModalOpen(false);
            setDeleteConfirm(null);
        };
        document.body.style.overflow = 'hidden';
        document.addEventListener('keydown', closeOnEscape);

        return () => {
            document.body.style.overflow = previousOverflow;
            document.removeEventListener('keydown', closeOnEscape);
        };
    }, [isModalOpen, deleteConfirm]);

    const closeEditor = () => {
        setIsModalOpen(false);
        setEditingItem(null);
        setCodeTouched(false);
        reset();
        clearErrors();
    };

    const openAdd = () => {
        reset();
        clearErrors();
        setEditingItem(null);
        setCodeTouched(false);
        setIsModalOpen(true);
    };

    const openEdit = item => {
        setEditingItem(item);
        setCodeTouched(true);
        setForm({
            name: item.name,
            code: item.code,
            discount_type: item.discount_type,
            discount_value: String(item.discount_value),
        });
        clearErrors();
        setIsModalOpen(true);
    };

    const handleNameChange = value => {
        setForm(previous => ({
            ...previous,
            name: value,
            code: codeTouched ? previous.code : suggestCode(value),
        }));
    };

    const handleSave = event => {
        event.preventDefault();

        const options = {
            preserveScroll: true,
            onSuccess: () => {
                toast.success(editingItem ? 'Kode referral diperbarui' : 'Kode referral ditambahkan');
                closeEditor();
            },
            onError: error => toast.error(Object.values(error)[0] || 'Kode referral gagal disimpan'),
        };

        if (editingItem) {
            put(route('admin.referral-codes.update', editingItem.id), options);
        } else {
            post(route('admin.referral-codes.store'), options);
        }
    };

    const handleToggle = item => {
        router.patch(route('admin.referral-codes.toggle', item.id), {}, {
            preserveScroll: true,
            onSuccess: () => toast.success(item.is_active ? 'Kode referral dinonaktifkan' : 'Kode referral diaktifkan'),
            onError: error => toast.error(error.message || 'Status kode referral gagal diubah'),
        });
    };

    const handleDelete = () => {
        router.delete(route('admin.referral-codes.destroy', deleteConfirm.id), {
            preserveScroll: true,
            onSuccess: () => {
                setDeleteConfirm(null);
                toast.success('Kode referral dihapus');
            },
            onError: error => toast.error(error.message || 'Kode referral gagal dihapus'),
        });
    };

    return (
        <AdminLayout>
            <Head title="Kode Referral - JAGGAD ACADEMY" />
            <main className="admin-page products-page categories-page referral-page">
                <header className="products-header categories-header">
                    <div>
                        <h1>Kode referral</h1>
                        <p>Atur nama mitra referral, kode yang dipakai pembeli, dan besaran potongannya.</p>
                    </div>
                    <button type="button" className="products-primary" onClick={openAdd}>
                        <Plus size={18} aria-hidden="true" />
                        Tambah kode
                    </button>
                </header>

                <section className="products-summary categories-summary" aria-label="Ringkasan kode referral">
                    <div><strong>{items.length}</strong><span>Total kode</span></div>
                    <div><strong>{activeCount}</strong><span>Kode aktif</span></div>
                    <div><strong>{items.length - activeCount}</strong><span>Kode nonaktif</span></div>
                </section>

                <section className="products-list" aria-labelledby="referral-list-title">
                    <div className="products-toolbar categories-toolbar">
                        <div>
                            <h2 id="referral-list-title">Daftar kode referral</h2>
                            <p>Potongan bisa berupa nominal rupiah atau persen dari total belanja.</p>
                        </div>
                        <label className="products-search categories-search">
                            <span className="sr-only">Cari kode referral</span>
                            <Search size={18} aria-hidden="true" />
                            <input
                                type="search"
                                placeholder="Cari nama atau kode"
                                value={search}
                                onChange={event => setSearch(event.target.value)}
                            />
                        </label>
                    </div>

                    <div className="admin-table-wrap">
                        <table className="admin-table products-table categories-table referral-table">
                            <thead>
                                <tr><th>Referral</th><th>Kode</th><th>Potongan</th><th>Status</th><th>Aksi</th></tr>
                            </thead>
                            <tbody>
                                {filtered.map(item => (
                                    <tr key={item.id}>
                                        <td data-label="Referral">
                                            <div className="referral-name">
                                                <span className="referral-icon"><Tag size={17} aria-hidden="true" /></span>
                                                <strong>{item.name}</strong>
                                            </div>
                                        </td>
                                        <td data-label="Kode"><span className="referral-code">{item.code}</span></td>
                                        <td data-label="Potongan">
                                            <strong className="referral-value">{formatDiscount(item)}</strong>
                                            <span className="referral-type">
                                                {item.discount_type === 'percent' ? 'Persen' : 'Nominal'}
                                            </span>
                                        </td>
                                        <td data-label="Status">
                                            <button
                                                type="button"
                                                className={`product-status ${item.is_active ? 'product-status--published' : 'product-status--draft'}`}
                                                onClick={() => handleToggle(item)}
                                                aria-label={item.is_active ? `Nonaktifkan ${item.code}` : `Aktifkan ${item.code}`}
                                            >
                                                {item.is_active ? 'Aktif' : 'Nonaktif'}
                                            </button>
                                        </td>
                                        <td data-label="Aksi">
                                            <div className="product-actions">
                                                <button type="button" className="product-edit" onClick={() => openEdit(item)}>
                                                    <Pencil size={16} aria-hidden="true" /> Edit
                                                </button>
                                                <button
                                                    type="button"
                                                    className="product-delete"
                                                    onClick={() => setDeleteConfirm(item)}
                                                    aria-label={`Hapus ${item.code}`}
                                                >
                                                    <Trash2 size={17} aria-hidden="true" />
                                                </button>
                                            </div>
                                        </td>
                                    </tr>
                                ))}
                                {filtered.length === 0 && (
                                    <tr>
                                        <td colSpan="5">
                                            <div className="products-empty">
                                                <Tag size={30} aria-hidden="true" />
                                                <h3>Kode referral tidak ditemukan</h3>
                                                <p>Coba kata kunci lain atau tambahkan kode referral baru.</p>
                                                {query && <button type="button" onClick={() => setSearch('')}>Reset pencarian</button>}
                                            </div>
                                        </td>
                                    </tr>
                                )}
                            </tbody>
                        </table>
                    </div>
                    <div className="products-list-footer">Menampilkan {filtered.length} dari {items.length} kode</div>
                </section>

                {isModalOpen && (
                    <div className="modal-overlay" onClick={closeEditor}>
                        <div className="modal categories-modal" role="dialog" aria-modal="true" aria-labelledby="referral-form-title" onClick={event => event.stopPropagation()}>
                            <div className="categories-modal-header">
                                <div>
                                    <h2 id="referral-form-title">{editingItem ? 'Edit kode referral' : 'Tambah kode referral'}</h2>
                                    <p>{editingItem ? 'Perbarui nama, kode, atau potongannya.' : 'Buat kode baru untuk mitra atau kampanye referral.'}</p>
                                </div>
                                <button type="button" className="categories-close" onClick={closeEditor} aria-label="Tutup form">
                                    <X size={20} aria-hidden="true" />
                                </button>
                            </div>

                            <form className="categories-form" onSubmit={handleSave}>
                                <div className="categories-form-grid">
                                    <div className="form-group">
                                        <label htmlFor="referral-name">Nama referral</label>
                                        <input
                                            id="referral-name"
                                            value={form.name}
                                            onChange={event => handleNameChange(event.target.value)}
                                            placeholder="Contoh: Komunitas Alumni"
                                            maxLength={100}
                                            aria-invalid={Boolean(errors.name)}
                                        />
                                        {errors.name && <span className="categories-error">{errors.name}</span>}
                                    </div>
                                    <div className="form-group">
                                        <label htmlFor="referral-code">Kode</label>
                                        <input
                                            id="referral-code"
                                            value={form.code}
                                            onChange={event => {
                                                setCodeTouched(true);
                                                setForm('code', event.target.value.toUpperCase());
                                            }}
                                            placeholder="ALUMNI10"
                                            maxLength={40}
                                            aria-invalid={Boolean(errors.code)}
                                        />
                                        <small>Huruf, angka, minus, dan garis bawah. Otomatis dari nama, bisa diubah.</small>
                                        {errors.code && <span className="categories-error">{errors.code}</span>}
                                    </div>
                                </div>

                                <div className="categories-form-grid">
                                    <div className="form-group">
                                        <label htmlFor="referral-type">Jenis potongan</label>
                                        <select
                                            id="referral-type"
                                            value={form.discount_type}
                                            onChange={event => setForm('discount_type', event.target.value)}
                                        >
                                            <option value="fixed">Nominal (Rp)</option>
                                            <option value="percent">Persen (%)</option>
                                        </select>
                                        {errors.discount_type && <span className="categories-error">{errors.discount_type}</span>}
                                    </div>
                                    <div className="form-group">
                                        <label htmlFor="referral-value">Jumlah potongan</label>
                                        <input
                                            id="referral-value"
                                            type="number"
                                            min="1"
                                            max={form.discount_type === 'percent' ? 100 : 100000000}
                                            step={form.discount_type === 'percent' ? '1' : '500'}
                                            value={form.discount_value}
                                            onChange={event => setForm('discount_value', event.target.value)}
                                            placeholder={form.discount_type === 'percent' ? '10' : '50000'}
                                            aria-invalid={Boolean(errors.discount_value)}
                                        />
                                        <small>
                                            {form.discount_type === 'percent'
                                                ? 'Maksimal 100% dari total belanja.'
                                                : 'Potongan rupiah tetap, maksimal Rp 100.000.000.'}
                                        </small>
                                        {errors.discount_value && <span className="categories-error">{errors.discount_value}</span>}
                                    </div>
                                </div>

                                <div className="modal-actions categories-modal-actions">
                                    <button type="button" className="btn-modal-cancel" onClick={closeEditor}>Batal</button>
                                    <button type="submit" className="btn-modal-save" disabled={processing}>
                                        {processing ? 'Menyimpan...' : editingItem ? 'Simpan perubahan' : 'Tambah kode'}
                                    </button>
                                </div>
                            </form>
                        </div>
                    </div>
                )}

                {deleteConfirm && (
                    <div className="modal-overlay" onClick={() => setDeleteConfirm(null)}>
                        <div className="modal products-delete-modal" role="dialog" aria-modal="true" aria-labelledby="delete-referral-title" onClick={event => event.stopPropagation()}>
                            <div className="products-delete-icon"><Trash2 size={24} aria-hidden="true" /></div>
                            <h3 id="delete-referral-title" className="modal-title">Hapus kode referral?</h3>
                            <p><strong>{deleteConfirm.code}</strong> milik {deleteConfirm.name} akan dihapus permanen.</p>
                            <div className="modal-actions">
                                <button type="button" className="btn-modal-cancel" onClick={() => setDeleteConfirm(null)}>Batal</button>
                                <button type="button" className="products-delete-confirm" onClick={handleDelete}>Hapus kode</button>
                            </div>
                        </div>
                    </div>
                )}
            </main>
        </AdminLayout>
    );
}
