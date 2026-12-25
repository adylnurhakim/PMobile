import 'package:flutter_test/flutter_test.dart';

import 'package:hello_world/config/dependency_injector.dart';
import 'package:hello_world/repositories/post_repository_impl.dart';
import 'package:hello_world/repositories/user_repository_impl.dart';

void main() {
  tearDown(() => DependencyInjector.instance.dispose());

  test('DependencyInjector menyediakan instance singleton', () {
    final injector = DependencyInjector.instance;

    expect(identical(injector, DependencyInjector.instance), true);
    expect(identical(injector.apiService, injector.apiService), true);
    expect(identical(injector.userRepository, injector.userRepository), true);
    expect(identical(injector.postRepository, injector.postRepository), true);
  });

  test('DependencyInjector mengembalikan implementasi repository', () {
    final injector = DependencyInjector.instance;

    expect(injector.userRepository, isA<UserRepositoryImpl>());
    expect(injector.postRepository, isA<PostRepositoryImpl>());
  });
}
