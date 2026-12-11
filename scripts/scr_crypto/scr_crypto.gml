/// @function crypto_letter_index
/// @description Converte uma letra A-Z em um indice de 0 a 25.
function crypto_letter_index(_letra) {
    return ord(string_upper(_letra)) - ord("A");
}

/// @function crypto_letter
/// @description Converte um indice em uma letra A-Z, normalizando voltas.
function crypto_letter(_indice) {
    while (_indice < 0) _indice += 26;
    while (_indice >= 26) _indice -= 26;
    return chr(ord("A") + _indice);
}

/// @function crypto_caesar_decode
/// @description Decifra texto usando deslocamento de Cesar.
function crypto_caesar_decode(_texto, _chave) {
    var _saida = "";
    for (var _i = 1; _i <= string_length(_texto); _i++) {
        var _letra = string_char_at(_texto, _i);
        var _valor = ord(_letra) - ord("A");
        if (_valor >= 0 && _valor < 26) {
            _saida += crypto_letter(_valor - _chave);
        } else {
            _saida += _letra;
        }
    }
    return _saida;
}

/// @function crypto_vigenere_encrypt
/// @description Cifra texto com chave repetida no padrao Vigenere.
function crypto_vigenere_encrypt(_texto, _chave) {
    var _saida = "";
    var _tamanho_chave = string_length(_chave);
    if (_tamanho_chave <= 0) return _texto;
    for (var _i = 1; _i <= string_length(_texto); _i++) {
        var _valor = crypto_letter_index(string_char_at(_texto, _i));
        var _indice_chave = ((_i - 1) mod _tamanho_chave) + 1;
        var _deslocamento = crypto_letter_index(string_char_at(_chave, _indice_chave));
        if (_valor >= 0 && _valor < 26) _saida += crypto_letter(_valor + _deslocamento);
        else _saida += string_char_at(_texto, _i);
    }
    return _saida;
}

/// @function crypto_vigenere_decrypt
/// @description Decifra texto com uma letra de chave para cada posicao.
function crypto_vigenere_decrypt(_texto, _fluxo_chave) {
    var _saida = "";
    var _tamanho_chave = string_length(_fluxo_chave);
    if (_tamanho_chave <= 0) return _texto;
    for (var _i = 1; _i <= string_length(_texto); _i++) {
        var _valor = crypto_letter_index(string_char_at(_texto, _i));
        var _indice_chave = ((_i - 1) mod _tamanho_chave) + 1;
        var _deslocamento = crypto_letter_index(string_char_at(_fluxo_chave, _indice_chave));
        if (_valor >= 0 && _valor < 26) _saida += crypto_letter(_valor - _deslocamento);
        else _saida += string_char_at(_texto, _i);
    }
    return _saida;
}

/// @function crypto_vigenere_replace
/// @description Troca uma letra do fluxo de chave, indice comeca em zero.
function crypto_vigenere_replace(_fluxo, _indice, _letra) {
    var _posicao = _indice + 1;
    var _sem_letra = string_delete(_fluxo, _posicao, 1);
    return string_insert(_letra, _sem_letra, _posicao);
}

/// @function crypto_xor_byte
/// @description XOR real de dois bytes, calculado bit a bit.
function crypto_xor_byte(_a, _b) {
    var _resultado = 0;
    var _peso = 1;
    var _resto_a = _a;
    var _resto_b = _b;
    repeat (8) {
        var _bit_a = _resto_a mod 2;
        var _bit_b = _resto_b mod 2;
        if (_bit_a != _bit_b) _resultado += _peso;
        _resto_a = floor(_resto_a / 2);
        _resto_b = floor(_resto_b / 2);
        _peso *= 2;
    }
    return _resultado;
}
