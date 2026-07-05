

<?php $__env->startSection('title', 'Pesona Nanas Madu LDU - Home'); ?>

<?php $__env->startSection('content'); ?>
<!-- Hero Section dengan Background Nanas -->
<section class="relative min-h-screen flex items-center overflow-hidden">
    <!-- Background Image dengan overlay -->
    <div class="absolute inset-0 z-0">
        <img src="<?php echo e(asset('images/nanasbg.jpg')); ?>" alt="Nanas Madu Background" class="w-full h-full object-cover">
        <div class="absolute inset-0 bg-gradient-to-r from-black/70 to-black/50"></div>
    </div>
    
    <!-- Decorative nanas elements -->
    <div class="absolute inset-0 z-0 overflow-hidden">
        <div class="absolute top-20 left-10 opacity-20 animate-bounce" style="animation-duration: 4s;">
            <i class="fas fa-pineapple text-7xl text-yellow-400"></i>
        </div>
        <div class="absolute bottom-20 right-10 opacity-20 animate-bounce" style="animation-duration: 5s; animation-delay: 1s;">
            <i class="fas fa-pineapple text-9xl text-yellow-400"></i>
        </div>
        <div class="absolute top-1/2 left-1/4 opacity-10 animate-pulse">
            <i class="fas fa-pineapple text-6xl text-yellow-300"></i>
        </div>
        <div class="absolute bottom-1/3 right-1/4 opacity-15 animate-pulse" style="animation-delay: 2s;">
            <i class="fas fa-pineapple text-8xl text-yellow-300"></i>
        </div>
    </div>
    
    <!-- Content -->
    <div class="container mx-auto px-6 relative z-10">
        <div class="max-w-3xl fade-in">
            <!-- Tagline kecil -->
            <div class="inline-block bg-yellow-500/20 backdrop-blur-sm border border-yellow-400/30 rounded-full px-4 py-1 mb-4">
                <span class="text-yellow-300 text-sm font-semibold">🍍 Nanas Madu Segar</span>
            </div>
            
            <h1 class="text-5xl md:text-7xl font-bold text-white mb-4 leading-tight drop-shadow-lg">
                NANAS MADU<br>SEGAR
            </h1>
            <p class="text-xl md:text-2xl text-white/90 mb-8 drop-shadow-md">
                Langsung dari Kebun,<br>Kualitas Terbaik untuk Anda
            </p>
            <div class="flex flex-wrap gap-4">
                <a href="<?php echo e(route('products')); ?>" class="inline-flex items-center bg-yellow-500 hover:bg-yellow-600 text-white px-8 py-3 rounded-lg font-semibold transition duration-300 transform hover:scale-105 shadow-lg">
                    Lihat Produk <i class="fas fa-arrow-right ml-2"></i>
                </a>
                <a href="<?php echo e(route('about')); ?>" class="inline-flex items-center bg-white/20 backdrop-blur-sm hover:bg-white/30 text-white px-8 py-3 rounded-lg font-semibold transition duration-300 border border-white/30">
                    Tentang Kami <i class="fas fa-info-circle ml-2"></i>
                </a>
            </div>
            
            <!-- Statistik -->
            <div class="grid grid-cols-3 gap-4 mt-12 pt-8 border-t border-white/20">
                <div>
                    <div class="text-2xl md:text-3xl font-bold text-yellow-400">2024</div>
                    <div class="text-sm text-white/70">Tahun Berdiri</div>
                </div>
                <div>
                    <div class="text-2xl md:text-3xl font-bold text-yellow-400">3000+</div>
                    <div class="text-sm text-white/70">Panen/Hari</div>
                </div>
                <div>
                    <div class="text-2xl md:text-3xl font-bold text-yellow-400">4</div>
                    <div class="text-sm text-white/70">Kota Tujuan</div>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- About Preview -->
<section class="py-20 bg-white">
    <div class="container mx-auto px-6">
        <div class="grid md:grid-cols-2 gap-12 items-center">
            <div class="fade-in">
                <span class="text-yellow-600 font-semibold">Tentang Kami</span>
                <h2 class="text-4xl font-bold text-gray-800 mt-2 mb-6">Pesona Nanas Madu LDU</h2>
                <p class="text-gray-600 leading-relaxed mb-4">
                    <strong>Pesona Nanas Madu LDU</strong> adalah usaha yang bergerak di bidang penjualan nanas madu segar berkualitas. 
                    Didirikan pada tahun <strong class="text-yellow-600">2024</strong> oleh <strong class="text-yellow-600">H. Muhsan</strong>.
                </p>
                <p class="text-gray-600 leading-relaxed mb-4">
                    Kami menyediakan nanas madu segar dengan kualitas terbaik yang dipanen setiap hari dari kebun yang berbeda. 
                    Dengan stok yang selalu tersedia karena langsung dari pengepul kebun, kami melayani pengiriman hingga 
                    <strong class="text-yellow-600">Sumbawa, Bima, Dompu, dan PT Nyumon</strong>.
                </p>
                <div class="flex items-center space-x-4 mt-6">
                    <div class="flex -space-x-2">
                        <div class="w-10 h-10 rounded-full bg-yellow-200 border-2 border-white flex items-center justify-center text-yellow-600 font-bold text-sm">3</div>
                    </div>
                    <span class="text-gray-600">Karyawan Berpengalaman</span>
                </div>
                <a href="<?php echo e(route('about')); ?>" class="inline-flex items-center text-green-600 font-semibold hover:text-green-700 mt-4">
                    Selengkapnya <i class="fas fa-arrow-right ml-2"></i>
                </a>
            </div>
            <div class="grid grid-cols-2 gap-4 fade-in">
                <img src="<?php echo e(asset('images/nanas1.jpg')); ?>" alt="Nanas Madu" class="rounded-lg shadow-lg w-full h-64 object-cover">
                <img src="<?php echo e(asset('images/nanas2.jpg')); ?>" alt="Kebun Nanas" class="rounded-lg shadow-lg w-full h-64 object-cover mt-8">
            </div>
        </div>
    </div>
</section>

<!-- Products Preview -->
<section class="py-20 bg-gray-50">
    <div class="container mx-auto px-6">
        <div class="text-center mb-12">
            <span class="text-yellow-600 font-semibold">Produk Kami</span>
            <h2 class="text-4xl font-bold text-gray-800 mt-2">Nanas Madu Segar</h2>
            <p class="text-gray-600 mt-4 max-w-2xl mx-auto">Nanas madu berkualitas dengan berbagai ukuran</p>
        </div>
        
        <div class="grid md:grid-cols-4 gap-6">
            <!-- Product 1 - Super -->
            <div class="product-card bg-white rounded-xl shadow-lg overflow-hidden transition duration-300">
                <div class="relative">
                    <img src="<?php echo e(asset('images/5kper1.jpeg')); ?>" alt="Nanas Super" class="w-full h-48 object-cover">
                    <span class="absolute top-2 right-2 bg-red-500 text-white text-xs px-2 py-1 rounded-full">Best</span>
                </div>
                <div class="p-4">
                    <h3 class="text-lg font-bold text-gray-800">Nanas Madu Super</h3>
                    <p class="text-gray-500 text-sm">Ukuran besar berkualitas premium</p>
                    <div class="mt-2">
                        <span class="text-yellow-600 font-bold text-xl">Rp 5.000</span>
                        <span class="text-gray-400 text-sm">/ biji</span>
                    </div>
                    <button onclick="orderNow('Nanas Madu Super', 5000)" class="w-full mt-3 bg-yellow-500 hover:bg-yellow-600 text-white px-4 py-2 rounded-lg transition text-sm">
                        <i class="fab fa-whatsapp mr-2"></i> Pesan
                    </button>
                </div>
            </div>

            <!-- Product 2 - Besar -->
            <div class="product-card bg-white rounded-xl shadow-lg overflow-hidden transition duration-300">
                <div class="relative">
                    <img src="<?php echo e(asset('images/3per10k.jpeg')); ?>" alt="Nanas Besar" class="w-full h-48 object-cover">
                    <span class="absolute top-2 right-2 bg-blue-500 text-white text-xs px-2 py-1 rounded-full">Populer</span>
                </div>
                <div class="p-4">
                    <h3 class="text-lg font-bold text-gray-800">Nanas Madu Besar</h3>
                    <p class="text-gray-500 text-sm">Ukuran besar untuk keluarga</p>
                    <div class="mt-2">
                        <span class="text-yellow-600 font-bold text-xl">Rp 10.000</span>
                        <span class="text-gray-400 text-sm">/ 3 biji</span>
                    </div>
                    <button onclick="orderNow('Nanas Madu Besar (3 biji)', 10000)" class="w-full mt-3 bg-yellow-500 hover:bg-yellow-600 text-white px-4 py-2 rounded-lg transition text-sm">
                        <i class="fab fa-whatsapp mr-2"></i> Pesan
                    </button>
                </div>
            </div>

            <!-- Product 3 - Tanggung -->
            <div class="product-card bg-white rounded-xl shadow-lg overflow-hidden transition duration-300">
                <div class="relative">
                    <img src="<?php echo e(asset('images/4per10k.jpeg')); ?>" alt="Nanas Tanggung" class="w-full h-48 object-cover">
                </div>
                <div class="p-4">
                    <h3 class="text-lg font-bold text-gray-800">Nanas Madu Tanggung</h3>
                    <p class="text-gray-500 text-sm">Ukuran sedang ekonomis</p>
                    <div class="mt-2">
                        <span class="text-yellow-600 font-bold text-xl">Rp 10.000</span>
                        <span class="text-gray-400 text-sm">/ 4 biji</span>
                    </div>
                    <button onclick="orderNow('Nanas Madu Tanggung (4 biji)', 10000)" class="w-full mt-3 bg-yellow-500 hover:bg-yellow-600 text-white px-4 py-2 rounded-lg transition text-sm">
                        <i class="fab fa-whatsapp mr-2"></i> Pesan
                    </button>
                </div>
            </div>

            <!-- Product 4 - Unyil -->
            <div class="product-card bg-white rounded-xl shadow-lg overflow-hidden transition duration-300">
                <div class="relative">
                    <img src="<?php echo e(asset('images/10per10.jpeg')); ?>" alt="Nanas Unyil" class="w-full h-48 object-cover">
                </div>
                <div class="p-4">
                    <h3 class="text-lg font-bold text-gray-800">Nanas Madu Unyil</h3>
                    <p class="text-gray-500 text-sm">Ukuran kecil untuk camilan</p>
                    <div class="mt-2">
                        <span class="text-yellow-600 font-bold text-xl">Rp 10.000</span>
                        <span class="text-gray-400 text-sm">/ 10 biji</span>
                    </div>
                    <button onclick="orderNow('Nanas Madu Unyil (10 biji)', 10000)" class="w-full mt-3 bg-yellow-500 hover:bg-yellow-600 text-white px-4 py-2 rounded-lg transition text-sm">
                        <i class="fab fa-whatsapp mr-2"></i> Pesan
                    </button>
                </div>
            </div>
        </div>

        <div class="text-center mt-12">
            <a href="<?php echo e(route('products')); ?>" class="inline-block bg-green-600 hover:bg-green-700 text-white px-8 py-3 rounded-lg font-semibold transition">
                Lihat Semua Produk <i class="fas fa-arrow-right ml-2"></i>
            </a>
        </div>
    </div>
</section>

<!-- Keunggulan -->
<section class="py-20 bg-white">
    <div class="container mx-auto px-6">
        <div class="text-center mb-12">
            <span class="text-yellow-600 font-semibold">Keunggulan</span>
            <h2 class="text-4xl font-bold text-gray-800 mt-2">Mengapa Memilih Kami?</h2>
        </div>
        <div class="grid md:grid-cols-4 gap-8 text-center">
            <div class="fade-in">
                <div class="bg-yellow-100 w-20 h-20 rounded-full flex items-center justify-center mx-auto mb-4">
                    <i class="fas fa-seedling text-3xl text-yellow-600"></i>
                </div>
                <h3 class="text-xl font-bold mb-2">Nanas Madu</h3>
                <p class="text-gray-600">Jenis nanas madu dengan rasa manis alami</p>
            </div>
            <div class="fade-in">
                <div class="bg-green-100 w-20 h-20 rounded-full flex items-center justify-center mx-auto mb-4">
                    <i class="fas fa-calendar-day text-3xl text-green-600"></i>
                </div>
                <h3 class="text-xl font-bold mb-2">Panen Setiap Hari</h3>
                <p class="text-gray-600">Dipanen setiap hari dari kebun yang berbeda</p>
            </div>
            <div class="fade-in">
                <div class="bg-blue-100 w-20 h-20 rounded-full flex items-center justify-center mx-auto mb-4">
                    <i class="fas fa-truck text-3xl text-blue-600"></i>
                </div>
                <h3 class="text-xl font-bold mb-2">Stok Tersedia</h3>
                <p class="text-gray-600">Stok selalu ada dari pengepul kebun</p>
            </div>
            <div class="fade-in">
                <div class="bg-purple-100 w-20 h-20 rounded-full flex items-center justify-center mx-auto mb-4">
                    <i class="fas fa-map-marked-alt text-3xl text-purple-600"></i>
                </div>
                <h3 class="text-xl font-bold mb-2">Kirim Luas</h3>
                <p class="text-gray-600">Sampai ke Sumbawa, Bima, Dompu & PT Nyumon</p>
            </div>
        </div>
    </div>
</section>

<!-- Call to Action -->
<section class="py-20 bg-gradient-to-r from-yellow-500 to-yellow-600 relative overflow-hidden">
    <div class="absolute inset-0 opacity-10">
        <i class="fas fa-pineapple text-9xl absolute top-10 left-10"></i>
        <i class="fas fa-pineapple text-7xl absolute bottom-10 right-10"></i>
        <i class="fas fa-pineapple text-6xl absolute top-1/2 left-1/2 transform -translate-x-1/2 -translate-y-1/2"></i>
    </div>
    <div class="container mx-auto px-6 text-center text-white relative z-10">
        <h2 class="text-4xl font-bold mb-4">Pesan Nanas Madu Segar</h2>
        <p class="text-xl mb-8">Dapatkan nanas madu segar berkualitas langsung dari kebun!</p>
        <a href="https://wa.me/6281234567890" target="_blank" class="inline-block bg-white text-yellow-600 px-8 py-3 rounded-lg font-semibold hover:bg-gray-100 transition shadow-lg">
            <i class="fab fa-whatsapp mr-2"></i> Pesan via WhatsApp
        </a>
    </div>
</section>

<script>
function orderNow(productName, price) {
    let message = `Halo, saya ingin memesan ${productName} (Rp ${new Intl.NumberFormat('id-ID').format(price)})`;
    window.open(`https://wa.me/6281234567890?text=${encodeURIComponent(message)}`, '_blank');
}
</script>
<?php $__env->stopSection(); ?>
<?php echo $__env->make('layouts.app', array_diff_key(get_defined_vars(), ['__data' => 1, '__path' => 1]))->render(); ?><?php /**PATH /var/www/html/umkm_nanas_ldu/resources/views/home/index.blade.php ENDPATH**/ ?>