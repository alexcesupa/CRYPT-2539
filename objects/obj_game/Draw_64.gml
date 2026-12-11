/// Interface em pixels nítidos: menus, diálogo, instruções e puzzles.
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_font(fnt_interface);
draw_set_alpha(1);

// Ferramentas pequenas deixam os terminais legíveis sem trocar a fonte do jogo.
var _texto_puzzle = function(_x, _y, _texto, _cor, _escala) {
    draw_set_color(_cor);
    draw_text_transformed(_x, _y, _texto, _escala, _escala, 0);
};
var _celula_puzzle = function(_x, _y, _largura, _altura, _texto, _cor, _selecionada, _escala) {
    draw_set_color(_selecionada ? global.p.concrete : global.p.dark);
    draw_rectangle(_x, _y, _x + _largura, _y + _altura, false);
    draw_set_color(_selecionada ? global.p.tech : global.p.metal);
    draw_rectangle(_x, _y, _x + _largura, _y + _altura, true);
    draw_set_halign(fa_center);
    draw_set_color(_cor);
    draw_text_transformed(_x + _largura * 0.5, _y + (_altura - 15) * 0.5, _texto, _escala, _escala, 0);
    draw_set_halign(fa_left);
};
var _bits_puzzle = function(_x, _y, _valor) {
    for (var _bi = 0; _bi < 8; _bi++) {
        var _divisor = power(2, 7 - _bi);
        var _bit = floor(_valor / _divisor) mod 2;
        var _bx = _x + _bi * 21;
        draw_set_color(_bit == 1 ? global.p.tech : global.p.concrete);
        draw_rectangle(_bx, _y, _bx + 18, _y + 17, false);
        draw_set_color(_bit == 1 ? global.p.tech : global.p.metal);
        draw_rectangle(_bx, _y, _bx + 18, _y + 17, true);
        draw_set_halign(fa_center);
        draw_set_color(_bit == 1 ? global.p.black : global.p.muted);
        draw_text_transformed(_bx + 9, _y + 1, string(_bit), 0.58, 0.58, 0);
        draw_set_halign(fa_left);
    }
};

// Plano de fundo em tela cheia para os menus e créditos.
var _tem_fundo_menu = (global.art.bg_menu >= 0);
if (global.game_state == "ending") {
    draw_set_color(c_black);
    draw_rectangle(0, 0, 640, 360, false);
} else if (global.game_state == "menu" || global.game_state == "credits") {
    if (_tem_fundo_menu) draw_sprite_ext(global.art.bg_menu, 0, 0, 0, 640 / 1672, 360 / 941, 0, c_white, 1);
    draw_set_alpha(global.game_state == "menu" ? 0.70 : 0.82);
    draw_set_color(global.p.dark);
    draw_rectangle(0, 0, 640, 360, false);
    draw_set_alpha(1);
}

if (global.game_state == "intro") {
    // Cartelas pretas; o alfa de texto muda em cada avanço para evitar cortes secos.
    var _titulos_intro = ["2539", "A GRANDE GUERRA", "CÉSAR", "BRICTÂNIA", "CRYPT: 2539"];
    var _textos_intro = [
        "A escassez de matérias-primas essenciais à sobrevivência das nações desencadeou uma guerra mundial.",
        "Nações entraram em colapso. Cidades foram devastadas. A população mundial foi drasticamente reduzida.",
        "Antes da guerra, era apenas um estudante de Ciência da Computação. Seus estudos foram interrompidos quando foi convocado.",
        "Antiga Grã-Bretanha. Após uma batalha, César foi capturado pelas forças inimigas.",
        "O conhecimento é a chave para a liberdade."
    ];
    draw_set_color(c_black);
    draw_rectangle(0, 0, 640, 360, false);
    draw_set_halign(fa_center);
    draw_set_alpha(global.intro_alpha);
    draw_set_color(c_white);
    draw_text_transformed(320, 102, _titulos_intro[global.intro_slide], 1.35, 1.35, 0);
    draw_text_ext(320, 166, _textos_intro[global.intro_slide], -1, 510);
    draw_set_color(c_white);
    draw_text(320, 282, string(global.intro_slide + 1) + "  /  5");
    draw_text(320, 310, "E  -  continuar                         ESC  -  pular introdução");
    draw_set_alpha(1);
    draw_set_halign(fa_left);
}
else if (global.game_state == "menu") {
    draw_set_alpha(0.54);
    draw_set_color(global.p.black);
    draw_rectangle(32, 40, 608, 280, false);
    draw_set_alpha(1);
    draw_set_color(global.p.metal);
    draw_rectangle(32, 40, 608, 41, false);
    draw_rectangle(32, 279, 608, 280, false);
    draw_set_color(global.p.tech);
    draw_rectangle(32, 40, 94, 43, false);
    draw_rectangle(42, 50, 47, 268, false);
    draw_set_color(global.p.muted);
    draw_text(66, 54, "ARQUIVO DE CAMPO  //  BRICTÂNIA, 2539");
    draw_set_color(global.p.white);
    draw_text_transformed(62, 100, "CRYPT: 2539", 1.5, 1.5, 0);
    draw_set_color(global.p.tech);
    draw_text(66, 151, "UMA FUGA NARRADA POR CRIPTOGRAFIA");
    draw_set_color(global.p.white);
    draw_text(66, 201, "E / ENTER  -  iniciar operação");
    draw_text(66, 226, "C  -  créditos");
    draw_set_color(global.p.muted);
    draw_text(66, 306, "CÉSAR  //  VIGENÈRE  //  XOR");
}
else if (global.game_state == "controls") {
    draw_set_alpha(0.84);
    draw_set_color(global.p.dark);
    draw_rectangle(50, 50, 590, 315, false);
    draw_set_alpha(1);
    draw_set_color(global.p.tech);
    draw_rectangle(50, 50, 590, 53, false);
    draw_set_halign(fa_center);
    draw_set_color(global.p.white);
    draw_text(320, 73, "CONTROLES // SEM COMBATE");
    draw_set_color(global.p.muted);
    draw_text(320, 120, "A / D  -  mover César pelos corredores");
    draw_text(320, 149, "E  -  usar trancas, terminais e avançar diálogos");
    draw_text(320, 178, "Setas  -  ajustar cifras e valores nos terminais");
    draw_text(320, 207, "ESC  -  pausar");
    draw_set_color(global.p.tech);
    draw_text(320, 258, "A história aparece em registros separados dos controles.");
    draw_text(320, 286, "E / ENTER / ESPAÇO  -  começar");
    draw_set_halign(fa_left);
}
else if (global.game_state == "credits") {
    draw_set_color(global.p.tech);
    draw_text(52, 43, "CRÉDITOS  //  ARQUIVO DE CAMPO");
    draw_set_color(global.p.white);
    draw_text(52, 91, "CRYPT: 2539");
    draw_text(52, 122, "Jogo educacional de criptografia");
    draw_text(52, 155, "Cifras demonstradas: César, Vigenère e XOR");
    draw_text(52, 188, "História de César em Brictânia, no ano 2539");
    draw_text(52, 221, "Feito por Alexandre Arthur Aragão Scalercio");
    draw_set_color(global.p.muted);
    draw_text(52, 286, "E / ENTER / ESC  -  voltar");
}
else if (global.game_state == "play") {
    draw_set_alpha(0.90);
    draw_set_color(global.p.dark);
    draw_rectangle(10, 7, 630, 34, false);
    draw_set_alpha(1);
    draw_set_color(global.p.tech);
    var _nome_fase = (global.stage == 1) ? "FASE 1 // O DESPERTAR" : ((global.stage == 2) ? ((global.segment == 1) ? "FASE 2 // CORREDOR DE ACESSO" : "FASE 2 // SALA DE COMUNICAÇÕES") : "FASE 3 // O ÚLTIMO PROTOCOLO");
    draw_text(18, 11, _nome_fase);

    var _perto_tranca_cela = (global.stage == 1 && global.segment == 0 && abs(global.player_x - 184) < 92);
    var _perto_porta_comunicacoes = (global.stage == 2 && global.segment == 2 && abs(global.player_x - 2290) < 92);
    var _perto_fim_corredor = (global.stage == 2 && global.segment == 1 && global.player_x > 1665);
    var _console_x = (global.stage == 2 && global.segment == 2) ? 2050 : 2750;
    var _perto_terminal = ((global.stage == 2 && global.segment == 2) || (global.stage == 3 && global.segment == 3)) && abs(global.player_x - _console_x) < 84;

    if (_perto_tranca_cela) {
        draw_set_color(global.p.dark);
        draw_rectangle(36, 310, 604, 339, false);
        draw_set_color(global.p.tech);
        var _texto_tranca = !global.solved_caesar ? "E  -  ACESSAR A TRANCA E DECIFRAR A MENSAGEM" : (global.cell_door_open ? "E  -  ATRAVESSAR A PORTA ABERTA" : "CIFRA VALIDADA  //  E  -  ABRIR A PORTA DA CELA");
        draw_set_halign(fa_center);
        draw_text(320, 317, _texto_tranca);
        draw_set_halign(fa_left);
    } else if (_perto_porta_comunicacoes) {
        draw_set_color(global.p.dark);
        draw_rectangle(36, 310, 604, 339, false);
        draw_set_color(global.p.tech);
        var _texto_porta2 = !global.solved_vigenere ? "PORTA A-2 SELADA  //  RESOLVA VIGENÈRE NO TERMINAL" : (global.comms_door_open ? ((global.comms_door_anim < 20) ? "PORTA A-2 ABRINDO..." : "E  -  ATRAVESSAR A PORTA A-2") : "E  -  DESTRAVAR A PORTA A-2");
        draw_set_halign(fa_center);
        draw_text(320, 317, _texto_porta2);
        draw_set_halign(fa_left);
    } else if (_perto_fim_corredor) {
        draw_set_color(global.p.dark);
        draw_rectangle(36, 310, 604, 339, false);
        draw_set_color(global.p.tech);
        draw_set_halign(fa_center);
        draw_text(320, 317, "SIGA À DIREITA  //  SALA DE COMUNICAÇÕES");
        draw_set_halign(fa_left);
    } else if (_perto_terminal) {
        draw_set_color(global.p.dark);
        draw_rectangle(185, 310, 455, 339, false);
        draw_set_color(global.p.tech);
        draw_text(211, 317, "E  -  ACESSAR TERMINAL");
    } else {
        var _em_zona_segura = (global.stage == 2 && global.segment == 1 && ((global.player_x >= 1140 && global.player_x <= 1240) || (global.player_x >= 1375 && global.player_x <= 1465) || (global.player_x >= 1595 && global.player_x <= 1665)))
            || (global.stage == 3 && global.segment == 3 && ((global.player_x >= 2400 && global.player_x <= 2470) || (global.player_x >= 2595 && global.player_x <= 2675) || (global.player_x >= 2820 && global.player_x <= 2895)));
        if (_em_zona_segura) {
            draw_set_color(global.p.dark);
            draw_rectangle(36, 310, 604, 339, false);
            draw_set_color(global.p.tech);
            draw_set_halign(fa_center);
            draw_text(320, 317, "ZONA DE PROTEÇÃO  //  A PATRULHA NÃO DETECTA CÉSAR");
            draw_set_halign(fa_left);
        }
    }
    if (global.notice_timer > 0) {
        draw_set_color(global.p.dark);
        draw_rectangle(30, 39, 610, 62, false);
        draw_set_color(global.p.alert);
        draw_set_halign(fa_center);
        draw_text(320, 43, global.notice_text);
        draw_set_halign(fa_left);
    }
}
else if (global.game_state == "dialog") {
    // Caixa fina de terminal com o retrato de César e leitura clara.
    draw_set_alpha(0.97);
    draw_set_color(global.p.dark);
    draw_rectangle(18, 236, 622, 344, false);
    draw_set_alpha(1);
    draw_set_color(global.p.metal);
    draw_rectangle(18, 236, 622, 237, false);
    draw_rectangle(18, 343, 622, 344, false);
    draw_set_color(global.p.tech);
    draw_rectangle(18, 236, 83, 239, false);
    draw_rectangle(557, 341, 622, 344, false);
    draw_set_color(global.p.concrete);
    draw_rectangle(30, 258, 91, 319, false);
    if (global.art.retrato >= 0) {
        draw_sprite_ext(global.art.retrato, 0, 33, 261, 0.046, 0.046, 0, c_white, 1);
    } else {
        draw_set_color(global.p.green);
        draw_rectangle(42, 270, 80, 308, false);
    }
    draw_set_color(global.p.tech);
    draw_text(104, 247, global.dialog_header);
    draw_set_color(global.p.muted);
    draw_text(512, 247, string(global.dialog_index + 1) + "/" + string(array_length(global.dialog_lines)));
    var _fala_atual = global.dialog_lines[global.dialog_index];
    var _texto_digitado = string_copy(_fala_atual, 1, global.dialog_chars);
    draw_set_color(global.p.white);
    draw_text_ext(104, 273, _texto_digitado, -1, 493);
    draw_set_color(global.p.tech);
    draw_text(530, 321, "E  >");
}
else if (global.game_state == "pause") {
    draw_set_alpha(0.88);
    draw_set_color(global.p.dark);
    draw_rectangle(0, 0, 640, 360, false);
    draw_set_alpha(1);
    draw_set_halign(fa_center);
    draw_set_color(global.p.tech);
    draw_text(320, 91, "PAUSA");
    draw_set_color(global.p.white);
    draw_text(320, 145, "E / ESC  -  continuar");
    draw_text(320, 171, "C  -  créditos");
    draw_text(320, 197, "Q  -  menu principal");
    draw_set_halign(fa_left);
}
else if (global.game_state == "puzzle_caesar") {
    draw_set_color(global.p.dark);
    draw_rectangle(18, 14, 622, 346, false);
    draw_set_color(global.p.metal);
    draw_rectangle(18, 14, 622, 15, false);
    draw_set_color(global.p.tech);
    draw_rectangle(18, 14, 112, 18, false);
    _texto_puzzle(34, 26, "TRANCA 01  /  CIFRA DE CÉSAR", global.p.white, 0.82);

    var _saida_cesar_ui = crypto_caesar_decode("OLEHUGDGH", global.caesar_shift);
    _texto_puzzle(40, 69, "CIFRADA", global.p.alert, 0.70);
    _texto_puzzle(40, 115, "DECIFRADA", global.p.tech, 0.70);
    for (var _ci = 0; _ci < 9; _ci++) {
        var _cx = 160 + _ci * 37;
        _celula_puzzle(_cx, 60, 31, 34, string_char_at("OLEHUGDGH", _ci + 1), global.p.alert, false, 0.84);
        _celula_puzzle(_cx, 106, 31, 34, string_char_at(_saida_cesar_ui, _ci + 1), global.p.tech, true, 0.84);
    }

    _texto_puzzle(40, 166, "PASSO ATUAL", global.p.white, 0.72);
    _celula_puzzle(196, 154, 38, 34, "-", global.p.tech, false, 0.85);
    _celula_puzzle(243, 154, 112, 34, string(global.caesar_shift), global.p.white, true, 0.82);
    _celula_puzzle(364, 154, 38, 34, "+", global.p.tech, false, 0.85);
    _texto_puzzle(42, 211, "Um passo transforma A em B; depois do Z, o alfabeto recomeça no A.", global.p.white, 0.68);
    _texto_puzzle(42, 239, "O mesmo movimento vale para todas as letras. Observe a saída ao ajustar.", global.p.muted, 0.66);
    _texto_puzzle(42, 285, "ESQUERDA / DIREITA  -  ajustar passos", global.p.muted, 0.67);
    _texto_puzzle(42, 320, "E  -  conferir mensagem                 ESC  -  pausar", global.p.tech, 0.68);
}
else if (global.game_state == "puzzle_vigenere") {
    draw_set_color(global.p.dark);
    draw_rectangle(16, 12, 624, 348, false);
    draw_set_color(global.p.metal);
    draw_rectangle(16, 12, 624, 13, false);
    draw_set_color(global.p.tech);
    draw_rectangle(16, 12, 124, 16, false);
    _texto_puzzle(30, 21, "TERMINAL 02  /  VIGENÈRE", global.p.white, 0.78);

    _texto_puzzle(34, 58, "CIFRADA", global.p.alert, 0.68);
    _texto_puzzle(34, 102, "PALAVRA-CHAVE", global.p.white, 0.68);
    _texto_puzzle(34, 146, "RESULTADO", global.p.tech, 0.68);
    var _saida_vig_ui = crypto_vigenere_decrypt(global.vig_cipher, global.vig_key);
    for (var _vi = 0; _vi < 6; _vi++) {
        var _vx = 206 + _vi * 35;
        _celula_puzzle(_vx, 48, 29, 33, string_char_at(global.vig_cipher, _vi + 1), global.p.alert, false, 0.79);
        _celula_puzzle(_vx, 92, 29, 33, string_char_at(global.vig_key, _vi + 1), global.p.white, _vi == global.vig_selected, 0.79);
        _celula_puzzle(_vx, 136, 29, 33, string_char_at(_saida_vig_ui, _vi + 1), global.p.tech, false, 0.79);
    }

    _texto_puzzle(32, 178, "Cada letra da chave marca um passo diferente; a palavra volta ao início quando termina.", global.p.white, 0.63);
    _texto_puzzle(32, 198, "A tabela acompanha a letra selecionada e mostra o movimento atual.", global.p.muted, 0.63);

    // Tabela alfabética interativa, atualizada conforme a posição e a letra da chave.
    var _celula = 18;
    var _tx = 108;
    var _ty = 224;
    var _letra_c = string_char_at(global.vig_cipher, global.vig_selected + 1);
    var _letra_p = string_char_at(_saida_vig_ui, global.vig_selected + 1);
    var _idx_p = crypto_letter_index(_letra_p);
    var _deslocamento_tab = crypto_letter_index(string_char_at(global.vig_key, global.vig_selected + 1));
    _texto_puzzle(28, _ty + 3, "ABERTA", global.p.muted, 0.58);
    _texto_puzzle(28, _ty + 22, "CIFRADA", global.p.muted, 0.58);
    for (var _tab = 0; _tab < 26; _tab++) {
        var _tab_x = _tx + _tab * _celula;
        var _selecionada_tab = (_tab == _idx_p);
        _celula_puzzle(_tab_x, _ty, 16, 17, crypto_letter(_tab), global.p.white, _selecionada_tab, 0.52);
        _celula_puzzle(_tab_x, _ty + 19, 16, 17, crypto_letter(_tab + _deslocamento_tab), global.p.tech, _selecionada_tab, 0.52);
    }
    _texto_puzzle(32, 270, "POSIÇÃO " + string(global.vig_selected + 1) + "  /  entrada " + _letra_c + "  /  saída " + _letra_p, global.p.white, 0.64);
    _texto_puzzle(32, 291, "César repete um passo; Vigenère deixa cada letra da chave escolher outro.", global.p.muted, 0.62);
    _texto_puzzle(32, 320, "ESQUERDA / DIREITA: posição  |  CIMA / BAIXO: chave  |  E: conferir", global.p.tech, 0.61);
}
else if (global.game_state == "puzzle_xor" || global.game_state == "xor_reveal") {
    draw_set_color(global.p.dark);
    draw_rectangle(14, 12, 626, 348, false);
    draw_set_color(global.p.metal);
    draw_rectangle(14, 12, 626, 13, false);
    draw_set_color(global.p.tech);
    draw_rectangle(14, 12, 121, 16, false);
    _texto_puzzle(30, 21, "TERMINAL 03  /  XOR", global.p.white, 0.78);
    _texto_puzzle(30, 48, "Mensagem original OK: bytes 79 e 75. A chave compara cada bit.", global.p.muted, 0.63);

    _texto_puzzle(42, 82, "CHAVE", global.p.white, 0.68);
    if (global.xor_step == 0) {
        _celula_puzzle(180, 70, 34, 31, "-", global.p.tech, false, 0.82);
        _celula_puzzle(222, 70, 102, 31, string(global.xor_key), global.p.white, true, 0.82);
        _celula_puzzle(332, 70, 34, 31, "+", global.p.tech, false, 0.82);
    } else {
        _celula_puzzle(180, 70, 186, 31, string(global.xor_key_used) + "  /  FIXA", global.p.white, true, 0.76);
    }

    var _xor_entrada_a = (global.xor_step >= 2) ? global.xor_cipher_a : 79;
    var _xor_entrada_b = (global.xor_step >= 2) ? global.xor_cipher_b : 75;
    var _xor_chave_ui = (global.xor_step == 0) ? global.xor_key : global.xor_key_used;
    var _xor_saida_a = crypto_xor_byte(_xor_entrada_a, _xor_chave_ui);
    var _xor_saida_b = crypto_xor_byte(_xor_entrada_b, _xor_chave_ui);
    var _xor_titulo_a = (global.xor_step >= 2) ? "BYTE 1  /  CIFRADO " + string(_xor_entrada_a) : "BYTE 1  /  O  /  ASCII 79";
    var _xor_titulo_b = (global.xor_step >= 2) ? "BYTE 2  /  CIFRADO " + string(_xor_entrada_b) : "BYTE 2  /  K  /  ASCII 75";
    var _rotulo_saida = (global.xor_step >= 2) ? "VOLTA" : "XOR";

    // Cada painel mostra os mesmos oito bits nas três etapas da comparação.
    for (var _grupo = 0; _grupo < 2; _grupo++) {
        var _px = (_grupo == 0) ? 22 : 326;
        draw_set_color(global.p.black);
        draw_rectangle(_px, 111, _px + 292, 218, false);
        draw_set_color(global.p.metal);
        draw_rectangle(_px, 111, _px + 292, 112, false);
        var _titulo_byte = (_grupo == 0) ? _xor_titulo_a : _xor_titulo_b;
        _texto_puzzle(_px + 8, 119, _titulo_byte, global.p.tech, 0.58);

        var _entrada_byte = (_grupo == 0) ? _xor_entrada_a : _xor_entrada_b;
        var _saida_byte = (_grupo == 0) ? _xor_saida_a : _xor_saida_b;
        _texto_puzzle(_px + 7, 143, "DADO", global.p.muted, 0.56);
        _bits_puzzle(_px + 80, 138, _entrada_byte);
        _texto_puzzle(_px + 7, 165, "CHAVE", global.p.muted, 0.56);
        _bits_puzzle(_px + 80, 160, _xor_chave_ui);
        _texto_puzzle(_px + 7, 187, _rotulo_saida, global.p.white, 0.56);
        _bits_puzzle(_px + 80, 182, _saida_byte);
        _texto_puzzle(_px + 250, 187, string(_saida_byte), global.p.tech, 0.56);
    }

    if (global.xor_step == 0) {
        _texto_puzzle(30, 226, "Observe os bits e os valores mudarem ao aplicar a chave.", global.p.white, 0.63);
    } else if (global.xor_step == 1) {
        _texto_puzzle(30, 226, "CIFRADO: " + string(global.xor_cipher_a) + " e " + string(global.xor_cipher_b) + "  /  E reaplica a mesma chave.", global.p.tech, 0.63);
    } else {
        _texto_puzzle(30, 226, "RECUPERADO: " + chr(_xor_saida_a) + chr(_xor_saida_b) + "  /  os bits voltaram ao início.", global.p.tech, 0.63);
    }
    _texto_puzzle(30, 251, "Bits iguais produzem 0; bits diferentes produzem 1.", global.p.white, 0.63);
    _texto_puzzle(30, 274, "A mesma chave recupera a mensagem. XOR sozinho não protege dados modernos.", global.p.muted, 0.61);
    if (global.xor_step == 0) {
        _texto_puzzle(30, 319, "ESQUERDA / DIREITA: escolher chave  |  E: aplicar  |  ESC: pausar", global.p.tech, 0.59);
    } else if (global.xor_step == 1) {
        _texto_puzzle(30, 319, "E  -  reaplicar a chave original                 ESC  -  pausar", global.p.tech, 0.63);
    } else if (global.game_state == "xor_reveal") {
        _texto_puzzle(30, 319, "DADOS RECUPERADOS  /  CONECTANDO À BASE...", global.p.tech, 0.63);
    } else {
        _texto_puzzle(30, 319, "E  -  sair do terminal                         ESC  -  pausar", global.p.tech, 0.63);
    }
}
else if (global.game_state == "ending") {
    draw_set_halign(fa_center);
    draw_set_color(global.p.tech);
    draw_text_transformed(320, 45, "TRANSMISSÃO ENCERRADA", 1.25, 1.25, 0);
    draw_set_color(global.p.white);
    draw_text(320, 104, "CRYPT: 2539");
    draw_set_color(global.p.muted);
    draw_text_ext(320, 157, "Em um mundo destruído pela guerra, o conhecimento ainda era capaz de mudar destinos.", -1, 520);
    draw_set_color(global.p.white);
    draw_text_transformed(320, 244, "FIM", 1.5, 1.5, 0);
    draw_set_color(global.p.tech);
    draw_text(320, 310, "ENTER  -  VER CRÉDITOS");
    draw_set_halign(fa_left);
}

// Revela a cela e o personagem somente depois das cinco cartelas.
if (global.game_state == "intro_transition") {
    draw_set_alpha(1 - clamp(global.intro_frame / 36, 0, 1));
    draw_set_color(c_black);
    draw_rectangle(0, 0, 640, 360, false);
}

// O diálogo com a base termina antes deste fade lento para preto.
if (global.game_state == "ending_fade") {
    draw_set_alpha(clamp(global.ending_fade / 90, 0, 1));
    draw_set_color(c_black);
    draw_rectangle(0, 0, 640, 360, false);
}

// O mapa troca sob uma breve passagem pelo escuro entre as fases.
if (global.phase_fade > 0) {
    var _fade_alpha = (global.phase_fade > 18) ? (36 - global.phase_fade) / 18 : global.phase_fade / 18;
    draw_set_alpha(clamp(_fade_alpha, 0, 1));
    draw_set_color(global.p.black);
    draw_rectangle(0, 0, 640, 360, false);
}

draw_set_alpha(1);
draw_set_color(c_white);
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_font(-1);
