import 'package:flutter_test/flutter_test.dart';

import 'package:hello_world/utils/validators.dart';

void main() {
  group('isValidEmail', () {
    test('menerima email dengan format valid', () {
      expect(Validators.isValidEmail('user@example.com'), true);
      expect(Validators.isValidEmail('nama.tengah@domain.co.id'), true);
      expect(Validators.isValidEmail('a@b.c'), true);
    });

    test('menolak email dengan format tidak valid', () {
      expect(Validators.isValidEmail(''), false);
      expect(Validators.isValidEmail('user@'), false);
      expect(Validators.isValidEmail('@example.com'), false);
      expect(Validators.isValidEmail('user.example.com'), false);
      expect(Validators.isValidEmail('user@domain'), false);
    });
  });

  group('sanitize', () {
    test('mengubah karakter berbahaya menjadi HTML entities', () {
      expect(
        Validators.sanitize('<script>alert("x")</script>'),
        '&lt;script&gt;alert(&quot;x&quot;)&lt;/script&gt;',
      );
      expect(Validators.sanitize("'onmouseover='"), '&#39;onmouseover=&#39;');
      expect(Validators.sanitize('Tom & Jerry'), 'Tom &amp; Jerry');
    });

    test('menghapus spasi di awal dan akhir', () {
      expect(Validators.sanitize('  <b>teks</b>  '), '&lt;b&gt;teks&lt;/b&gt;');
    });

    test('teks biasa tidak berubah', () {
      expect(Validators.sanitize('Halo Dunia 123'), 'Halo Dunia 123');
    });
  });

  group('validateText', () {
    test('menolak input kosong atau null', () {
      expect(
        Validators.validateText(null, fieldName: 'Nama'),
        'Nama tidak boleh kosong',
      );
      expect(
        Validators.validateText('', fieldName: 'Nama'),
        'Nama tidak boleh kosong',
      );
      expect(
        Validators.validateText('   ', fieldName: 'Nama'),
        'Nama tidak boleh kosong',
      );
    });

    test('menolak input di luar batas panjang', () {
      expect(
        Validators.validateText('ab', fieldName: 'Nama', minLength: 3, maxLength: 10),
        'Nama harus antara 3-10 karakter',
      );
      expect(
        Validators.validateText(
          'abcdefghijk',
          fieldName: 'Nama',
          minLength: 3,
          maxLength: 10,
        ),
        'Nama harus antara 3-10 karakter',
      );
    });

    test('menerima input pada batas panjang yang diizinkan', () {
      expect(
        Validators.validateText('abc', fieldName: 'Nama', minLength: 3, maxLength: 10),
        null,
      );
      expect(
        Validators.validateText(
          'abcdefghij',
          fieldName: 'Nama',
          minLength: 3,
          maxLength: 10,
        ),
        null,
      );
      expect(
        Validators.validateText('  abc  ', fieldName: 'Nama', minLength: 3, maxLength: 10),
        null,
      );
    });

    test('menggunakan nilai default fieldName dan panjang 1-100', () {
      expect(Validators.validateText('halo'), null);
      expect(
        Validators.validateText('a' * 101),
        'Field harus antara 1-100 karakter',
      );
    });
  });

  group('validateEmail', () {
    test('mengembalikan pesan error untuk input tidak valid', () {
      expect(Validators.validateEmail(null), 'Email tidak boleh kosong');
      expect(Validators.validateEmail('  '), 'Email tidak boleh kosong');
      expect(Validators.validateEmail('bukan-email'), 'Format email tidak valid');
    });

    test('mengembalikan null untuk email valid', () {
      expect(Validators.validateEmail('user@example.com'), null);
    });
  });

  group('validatePhone', () {
    test('menerima nomor 10-13 digit angka', () {
      expect(Validators.validatePhone('0812345678'), null);
      expect(Validators.validatePhone('0812345678901'), null);
    });

    test('menolak nomor kosong, terlalu pendek/panjang, atau mengandung huruf', () {
      expect(Validators.validatePhone(null), 'Nomor telepon tidak boleh kosong');
      expect(
        Validators.validatePhone('0812'),
        'Nomor telepon harus berupa angka 10-13 digit',
      );
      expect(
        Validators.validatePhone('08123456789012'),
        'Nomor telepon harus berupa angka 10-13 digit',
      );
      expect(
        Validators.validatePhone('0812abc45678'),
        'Nomor telepon harus berupa angka 10-13 digit',
      );
    });
  });

  group('validateUrl', () {
    test('menerima URL dengan http:// atau https://', () {
      expect(Validators.validateUrl('https://example.com'), null);
      expect(Validators.validateUrl('http://localhost:8080/path'), null);
    });

    test('menolak URL kosong atau tanpa skema http/https', () {
      expect(Validators.validateUrl(null), 'URL tidak boleh kosong');
      expect(
        Validators.validateUrl('example.com'),
        'URL harus dimulai dengan http:// atau https://',
      );
      expect(
        Validators.validateUrl('ftp://example.com'),
        'URL harus dimulai dengan http:// atau https://',
      );
      expect(Validators.validateUrl('https://'), 'Format URL tidak valid');
    });
  });

  group('validatePassword', () {
    test('menerima password yang memenuhi semua aturan', () {
      expect(Validators.validatePassword('Rahasia1!'), null);
      expect(Validators.validatePassword('P4ssw0rd#'), null);
    });

    test('menolak password yang tidak memenuhi aturan', () {
      expect(Validators.validatePassword(null), 'Password tidak boleh kosong');
      expect(Validators.validatePassword('Aa1!'), 'Password minimal 8 karakter');
      expect(
        Validators.validatePassword('rahasia1!'),
        'Password harus mengandung huruf kapital',
      );
      expect(
        Validators.validatePassword('Rahasia!!'),
        'Password harus mengandung angka',
      );
      expect(
        Validators.validatePassword('Rahasia123'),
        'Password harus mengandung simbol',
      );
    });
  });
}
