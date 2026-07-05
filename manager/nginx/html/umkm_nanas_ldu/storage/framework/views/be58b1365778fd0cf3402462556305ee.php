<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="csrf-token" content="<?php echo e(csrf_token()); ?>">
    <title><?php echo $__env->yieldContent('title', 'Pesona Nanas Madu LDU - Nanas Madu Segar'); ?></title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css" rel="stylesheet">
    <style>
        /* Hero Pattern */
        .hero-pattern {
            background-image: linear-gradient(rgba(0,0,0,0.6), rgba(0,0,0,0.6)), url('/images/nanas-hero.jpg');
            background-size: cover;
            background-position: center;
            background-attachment: fixed;
        }

        /* Product Card Hover */
        .product-card {
            transition: all 0.3s ease;
        }
        .product-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 20px 40px rgba(0,0,0,0.15);
        }

        /* WhatsApp Float */
        .whatsapp-float {
            position: fixed;
            bottom: 30px;
            right: 30px;
            z-index: 100;
            transition: all 0.3s ease;
        }
        .whatsapp-float:hover {
            transform: scale(1.1);
            box-shadow: 0 10px 30px rgba(34, 197, 94, 0.4);
        }

        /* Animations */
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(30px); }
            to { opacity: 1; transform: translateY(0); }
        }
        .fade-in {
            animation: fadeIn 0.8s ease-out forwards;
        }

        @keyframes bounce {
            0%, 100% { transform: translateY(0); }
            50% { transform: translateY(-15px); }
        }
        .animate-bounce {
            animation: bounce 3s ease-in-out infinite;
        }

        @keyframes pulse {
            0%, 100% { opacity: 0.1; transform: scale(1); }
            50% { opacity: 0.2; transform: scale(1.05); }
        }
        .animate-pulse {
            animation: pulse 4s ease-in-out infinite;
        }

        @keyframes float {
            0%, 100% { transform: translateY(0px) rotate(0deg); }
            50% { transform: translateY(-10px) rotate(5deg); }
        }
        .animate-float {
            animation: float 6s ease-in-out infinite;
        }

        /* Dropdown styles */
        .dropdown-menu {
            display: none;
            position: absolute;
            right: 0;
            margin-top: 0.5rem;
            width: 220px;
            background: white;
            border-radius: 0.75rem;
            box-shadow: 0 20px 60px rgba(0,0,0,0.15);
            z-index: 50;
            overflow: hidden;
            border: 1px solid rgba(0,0,0,0.05);
        }
        .dropdown:hover .dropdown-menu {
            display: block;
        }

        .dropdown-menu a, .dropdown-menu button {
            display: flex;
            align-items: center;
            padding: 0.75rem 1.25rem;
            color: #374151;
            transition: all 0.2s ease;
            font-size: 0.9rem;
            width: 100%;
            text-align: left;
        }
        .dropdown-menu a:hover, .dropdown-menu button:hover {
            background: #FEF3C7;
            color: #D97706;
        }
        .dropdown-menu a i, .dropdown-menu button i {
            width: 20px;
            margin-right: 10px;
        }
        .dropdown-menu .dropdown-divider {
            border-top: 1px solid #E5E7EB;
            margin: 0.25rem 0;
        }
        .dropdown-menu .dropdown-danger {
            color: #DC2626;
        }
        .dropdown-menu .dropdown-danger:hover {
            background: #FEE2E2;
            color: #DC2626;
        }

        /* Logo styles */
        .logo-text {
            font-family: 'Arial Black', 'Impact', sans-serif;
            letter-spacing: 2px;
            background: linear-gradient(135deg, #15803D, #166534);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }
        .logo-sub {
            font-family: 'Arial', sans-serif;
            letter-spacing: 2px;
            font-weight: 600;
            color: #9CA3AF;
        }

        /* Navbar link styles */
        .nav-link {
            position: relative;
            transition: all 0.3s ease;
        }
        .nav-link::after {
            content: '';
            position: absolute;
            bottom: -4px;
            left: 0;
            width: 0;
            height: 2px;
            background: #D97706;
            transition: width 0.3s ease;
        }
        .nav-link:hover::after,
        .nav-link.active::after {
            width: 100%;
        }
        .nav-link.active {
            color: #D97706;
        }

        /* Mobile menu improvements */
        .mobile-menu-link {
            transition: all 0.2s ease;
            padding: 0.75rem 0;
            border-bottom: 1px solid #F3F4F6;
        }
        .mobile-menu-link:hover {
            color: #D97706;
            padding-left: 0.5rem;
        }
        .mobile-menu-link:last-child {
            border-bottom: none;
        }

        /* Responsive fixes */
        @media (max-width: 768px) {
            .logo-text {
                font-size: 1.25rem;
            }
            .whatsapp-float {
                bottom: 20px;
                right: 20px;
                padding: 0.75rem;
            }
            .whatsapp-float i {
                font-size: 1.5rem;
            }
        }
    </style>
</head>
<body class="font-sans antialiased bg-gray-50">
    
    <!-- WhatsApp Float Button -->
    <a href="https://wa.me/6281234567890" target="_blank" 
       class="whatsapp-float bg-green-500 hover:bg-green-600 text-white p-4 rounded-full shadow-lg transition-all duration-300"
       aria-label="WhatsApp">
        <i class="fab fa-whatsapp text-2xl"></i>
    </a>

    <!-- Navbar -->
    <nav class="bg-white shadow-lg fixed w-full z-50 top-0 transition-all duration-300" id="navbar">
        <div class="container mx-auto px-4 sm:px-6 py-3 md:py-4">
            <div class="flex justify-between items-center">
                <!-- Logo -->
                <a href="<?php echo e(route('home')); ?>" class="flex items-center space-x-3 group">
                    <img src="<?php echo e(asset('images/logo.png')); ?>" 
                         alt="Logo Pesona Nanas Madu LDU" 
                         class="h-14 sm:h-16 w-auto transition-transform duration-300 group-hover:scale-105">
                    <div>
                        <div class="logo-text text-xl sm:text-2xl font-bold">PESONA NANAS LDU</div>
                        <div class="logo-sub text-[10px] sm:text-xs tracking-widest">DARI ALAM, UNTUK ANDA</div>
                    </div>
                </a>
                
                <!-- Desktop Menu -->
                <div class="hidden md:flex items-center space-x-6 lg:space-x-8">
                    <a href="<?php echo e(route('home')); ?>" 
                       class="nav-link text-gray-700 hover:text-yellow-600 transition font-medium <?php echo e(request()->routeIs('home') ? 'active' : ''); ?>">
                        Home
                    </a>
                    <a href="<?php echo e(route('about')); ?>" 
                       class="nav-link text-gray-700 hover:text-yellow-600 transition font-medium <?php echo e(request()->routeIs('about') ? 'active' : ''); ?>">
                        About Us
                    </a>
                    <a href="<?php echo e(route('products')); ?>" 
                       class="nav-link text-gray-700 hover:text-yellow-600 transition font-medium <?php echo e(request()->routeIs('products') ? 'active' : ''); ?>">
                        Our Products
                    </a>
                    <a href="<?php echo e(route('articles')); ?>" 
                       class="nav-link text-gray-700 hover:text-yellow-600 transition font-medium <?php echo e(request()->routeIs('articles') ? 'active' : ''); ?>">
                        Article
                    </a>
                    <a href="<?php echo e(route('contact')); ?>" 
                       class="nav-link text-gray-700 hover:text-yellow-600 transition font-medium <?php echo e(request()->routeIs('contact') ? 'active' : ''); ?>">
                        Contact Us
                    </a>
                    
                    <!-- Menu Login / Admin -->
                    <?php if(auth()->guard('admin')->check()): ?>
                        <div class="relative dropdown">
                            <button class="flex items-center space-x-2 text-gray-700 hover:text-yellow-600 transition font-medium px-3 py-2 rounded-lg hover:bg-yellow-50">
                                <i class="fas fa-user-shield"></i>
                                <span><?php echo e(Auth::guard('admin')->user()->name); ?></span>
                                <i class="fas fa-chevron-down text-xs ml-1"></i>
                            </button>
                            <div class="dropdown-menu">
                                <a href="<?php echo e(route('admin.dashboard')); ?>">
                                    <i class="fas fa-tachometer-alt"></i> Dashboard
                                </a>
                                <a href="<?php echo e(route('admin.products')); ?>">
                                    <i class="fas fa-box"></i> Manage Products
                                </a>
                                <a href="<?php echo e(route('admin.articles')); ?>">
                                    <i class="fas fa-newspaper"></i> Manage Articles
                                </a>
                                <a href="<?php echo e(route('admin.messages')); ?>">
                                    <i class="fas fa-envelope"></i> Messages
                                    <?php
                                        $unreadCount = \App\Models\Contact::where('is_read', false)->count();
                                    ?>
                                    <?php if($unreadCount > 0): ?>
                                        <span class="ml-auto bg-red-500 text-white text-xs px-2 py-0.5 rounded-full"><?php echo e($unreadCount); ?></span>
                                    <?php endif; ?>
                                </a>
                                <div class="dropdown-divider"></div>
                                <form action="<?php echo e(route('admin.logout')); ?>" method="POST">
                                    <?php echo csrf_field(); ?>
                                    <button type="submit" class="dropdown-danger">
                                        <i class="fas fa-sign-out-alt"></i> Logout
                                    </button>
                                </form>
                            </div>
                        </div>
                    <?php else: ?>
                        <a href="<?php echo e(route('admin.login')); ?>" 
                           class="bg-yellow-500 hover:bg-yellow-600 text-white px-5 py-2.5 rounded-lg transition-all duration-300 font-medium flex items-center space-x-2 shadow-md hover:shadow-lg transform hover:scale-105">
                            <i class="fas fa-user-lock"></i>
                            <span>Login Admin</span>
                        </a>
                    <?php endif; ?>
                </div>

                <!-- Mobile Menu Button -->
                <button id="mobile-menu-btn" 
                        class="md:hidden text-gray-700 focus:outline-none hover:text-yellow-600 transition p-2 rounded-lg hover:bg-yellow-50"
                        aria-label="Toggle menu">
                    <i class="fas fa-bars text-2xl"></i>
                </button>
            </div>

            <!-- Mobile Menu -->
            <div id="mobile-menu" class="hidden md:hidden mt-3 pt-3 border-t border-gray-100">
                <a href="<?php echo e(route('home')); ?>" class="mobile-menu-link block text-gray-700 hover:text-yellow-600 font-medium">Home</a>
                <a href="<?php echo e(route('about')); ?>" class="mobile-menu-link block text-gray-700 hover:text-yellow-600 font-medium">About Us</a>
                <a href="<?php echo e(route('products')); ?>" class="mobile-menu-link block text-gray-700 hover:text-yellow-600 font-medium">Our Products</a>
                <a href="<?php echo e(route('articles')); ?>" class="mobile-menu-link block text-gray-700 hover:text-yellow-600 font-medium">Article</a>
                <a href="<?php echo e(route('contact')); ?>" class="mobile-menu-link block text-gray-700 hover:text-yellow-600 font-medium">Contact Us</a>
                
                <!-- Mobile Login Menu -->
                <?php if(auth()->guard('admin')->check()): ?>
                    <div class="mt-3 pt-3 border-t border-gray-200">
                        <div class="px-2 py-2 text-gray-700 font-semibold flex items-center">
                            <i class="fas fa-user-shield mr-2 text-yellow-600"></i> 
                            <?php echo e(Auth::guard('admin')->user()->name); ?>

                        </div>
                        <a href="<?php echo e(route('admin.dashboard')); ?>" class="mobile-menu-link block text-gray-700 hover:text-yellow-600">
                            <i class="fas fa-tachometer-alt mr-2"></i> Dashboard
                        </a>
                        <a href="<?php echo e(route('admin.products')); ?>" class="mobile-menu-link block text-gray-700 hover:text-yellow-600">
                            <i class="fas fa-box mr-2"></i> Manage Products
                        </a>
                        <a href="<?php echo e(route('admin.articles')); ?>" class="mobile-menu-link block text-gray-700 hover:text-yellow-600">
                            <i class="fas fa-newspaper mr-2"></i> Manage Articles
                        </a>
                        <form action="<?php echo e(route('admin.logout')); ?>" method="POST" class="mt-2">
                            <?php echo csrf_field(); ?>
                            <button type="submit" class="w-full text-left py-2 px-2 text-red-600 hover:text-red-700 font-medium">
                                <i class="fas fa-sign-out-alt mr-2"></i> Logout
                            </button>
                        </form>
                    </div>
                <?php else: ?>
                    <a href="<?php echo e(route('admin.login')); ?>" class="mobile-menu-link block text-yellow-600 font-semibold mt-2">
                        <i class="fas fa-user-lock mr-2"></i> Login Admin
                    </a>
                <?php endif; ?>
            </div>
        </div>
    </nav>

    <main class="pt-16 md:pt-20">
        <?php echo $__env->yieldContent('content'); ?>
    </main>

    <!-- Footer -->
    <footer class="bg-gray-900 text-white pt-12 pb-6">
        <div class="container mx-auto px-4 sm:px-6">
            <div class="grid grid-cols-1 sm:grid-cols-2 md:grid-cols-4 gap-8 mb-8">
                <div>
                    <a href="<?php echo e(route('home')); ?>" class="flex items-center space-x-2 mb-4">
                        <img src="<?php echo e(asset('images/logo.png')); ?>" alt="Logo Pesona Nanas LDU" class="h-12 w-auto">
                        <div>
                            <h3 class="text-xl font-bold leading-tight">PESONA NANAS<br>LDU</h3>
                            <p class="text-xs text-gray-400 tracking-widest">DARI ALAM, UNTUK ANDA</p>
                        </div>
                    </a>
                    <p class="text-gray-400 text-sm">Produsen nanas madu segar berkualitas sejak 2024.</p>
                    <div class="mt-3 flex items-center space-x-2">
                        <span class="inline-block bg-green-500/20 text-green-400 text-xs px-2 py-1 rounded-full">100% ALAMI</span>
                        <span class="inline-block bg-yellow-500/20 text-yellow-400 text-xs px-2 py-1 rounded-full">SEGAR</span>
                    </div>
                </div>
                <div>
                    <h4 class="text-lg font-semibold mb-4 text-white">Quick Links</h4>
                    <ul class="space-y-2 text-sm">
                        <li><a href="<?php echo e(route('home')); ?>" class="text-gray-400 hover:text-yellow-500 transition">Home</a></li>
                        <li><a href="<?php echo e(route('about')); ?>" class="text-gray-400 hover:text-yellow-500 transition">About Us</a></li>
                        <li><a href="<?php echo e(route('products')); ?>" class="text-gray-400 hover:text-yellow-500 transition">Products</a></li>
                        <li><a href="<?php echo e(route('articles')); ?>" class="text-gray-400 hover:text-yellow-500 transition">Articles</a></li>
                    </ul>
                </div>
                <div>
                    <h4 class="text-lg font-semibold mb-4 text-white">Info Perusahaan</h4>
                    <ul class="space-y-2 text-sm text-gray-400">
                        <li><span class="text-gray-500">Pemilik:</span> H. Muhsan</li>
                        <li><span class="text-gray-500">Berdiri:</span> 2024</li>
                        <li><span class="text-gray-500">Karyawan:</span> 3 Orang</li>
                        <li><span class="text-gray-500">Jenis:</span> Nanas Madu</li>
                    </ul>
                </div>
                <div>
                    <h4 class="text-lg font-semibold mb-4 text-white">Follow Us</h4>
                    <div class="flex space-x-4">
                        <a href="#" class="text-gray-400 hover:text-yellow-500 text-2xl transition-transform hover:scale-110 inline-block">
                            <i class="fab fa-facebook"></i>
                        </a>
                        <a href="#" class="text-gray-400 hover:text-yellow-500 text-2xl transition-transform hover:scale-110 inline-block">
                            <i class="fab fa-instagram"></i>
                        </a>
                        <a href="#" class="text-gray-400 hover:text-yellow-500 text-2xl transition-transform hover:scale-110 inline-block">
                            <i class="fab fa-youtube"></i>
                        </a>
                        <a href="#" class="text-gray-400 hover:text-yellow-500 text-2xl transition-transform hover:scale-110 inline-block">
                            <i class="fab fa-tiktok"></i>
                        </a>
                    </div>
                    <div class="mt-4">
                        <p class="text-sm text-gray-400">
                            <i class="fas fa-phone mr-2"></i> +62 812 3456 7890
                        </p>
                        <p class="text-sm text-gray-400 mt-1">
                            <i class="fas fa-envelope mr-2"></i> info@pesonananasmadu.com
                        </p>
                    </div>
                </div>
            </div>
            <div class="border-t border-gray-800 pt-6 text-center text-gray-400 text-sm">
                <p>&copy; <?php echo e(date('Y')); ?> Pesona Nanas LDU. All rights reserved.</p>
            </div>
        </div>
    </footer>

    <script>
        // Mobile menu toggle
        document.addEventListener('DOMContentLoaded', function() {
            const btn = document.getElementById('mobile-menu-btn');
            const menu = document.getElementById('mobile-menu');
            
            if (btn && menu) {
                btn.addEventListener('click', function(e) {
                    e.stopPropagation();
                    menu.classList.toggle('hidden');
                });
                
                // Close menu when clicking outside
                document.addEventListener('click', function(e) {
                    if (!menu.classList.contains('hidden') && 
                        !menu.contains(e.target) && 
                        !btn.contains(e.target)) {
                        menu.classList.add('hidden');
                    }
                });
            }
            
            // Navbar scroll effect
            const navbar = document.getElementById('navbar');
            let lastScroll = 0;
            
            window.addEventListener('scroll', function() {
                const currentScroll = window.pageYOffset || document.documentElement.scrollTop;
                
                if (currentScroll > 100) {
                    navbar.classList.add('shadow-2xl');
                    navbar.style.background = 'rgba(255, 255, 255, 0.95)';
                    navbar.style.backdropFilter = 'blur(10px)';
                } else {
                    navbar.classList.remove('shadow-2xl');
                    navbar.style.background = 'white';
                    navbar.style.backdropFilter = 'none';
                }
                
                lastScroll = currentScroll;
            });
        });
    </script>
</body>
</html><?php /**PATH /var/www/html/umkm_nanas_ldu/resources/views/layouts/app.blade.php ENDPATH**/ ?>