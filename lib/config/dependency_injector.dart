import '../repositories/post_repository.dart';
import '../repositories/post_repository_impl.dart';
import '../repositories/user_repository.dart';
import '../repositories/user_repository_impl.dart';
import '../services/api_service.dart';

/// Dependency injector sederhana menggunakan pola singleton.
///
/// Class ini menyediakan satu instance [ApiService] yang dibagikan
/// ke seluruh repository, sehingga koneksi HTTP dapat digunakan ulang
/// dan mudah diganti saat testing.
class DependencyInjector {
  DependencyInjector._();

  /// Instance tunggal yang digunakan seluruh aplikasi.
  static final DependencyInjector instance = DependencyInjector._();

  ApiService? _apiService;
  UserRepository? _userRepository;
  PostRepository? _postRepository;

  /// Instance tunggal [ApiService].
  ApiService get apiService => _apiService ??= ApiService();

  /// Repository untuk data pengguna.
  UserRepository get userRepository =>
      _userRepository ??= UserRepositoryImpl(apiService: apiService);

  /// Repository untuk data post.
  PostRepository get postRepository =>
      _postRepository ??= PostRepositoryImpl(apiService: apiService);

  /// Menutup resource dan mengosongkan instance.
  ///
  /// Setelah dipanggil, instance akan dibuat ulang saat diakses kembali.
  void dispose() {
    _apiService?.dispose();
    _apiService = null;
    _userRepository = null;
    _postRepository = null;
  }
}
