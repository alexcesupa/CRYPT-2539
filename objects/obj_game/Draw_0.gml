/// Cenário por sala, com colisões invisíveis e áreas externas em preto absoluto.
draw_set_alpha(1);
draw_set_color(c_black);
draw_rectangle(0, 0, 3006, 360, false);

// Renderiza somente a arte do ambiente ativo; as demais salas não aparecem ao lado.
var _escala_cenario = 640 / 1672;
if (global.stage == 1 && global.segment == 0) {
    if (global.art.bg_cela >= 0) draw_sprite_ext(global.art.bg_cela, 0, 0, -2, 0.5, 0.5, 0, c_white, 1);
} else if (global.stage == 2 && global.segment == 1) {
    if (global.art.bg_corredor >= 0) draw_sprite_ext(global.art.bg_corredor, 0, 1086, 18, _escala_cenario, _escala_cenario, 0, c_white, 1);
} else if (global.stage == 2 && global.segment == 2) {
    if (global.art.bg_comunicacoes >= 0) draw_sprite_ext(global.art.bg_comunicacoes, 0, 1726, 18, _escala_cenario, _escala_cenario, 0, c_white, 1);
} else if (global.stage == 3 && global.segment == 3) {
    if (global.art.bg_armazem >= 0) draw_sprite_ext(global.art.bg_armazem, 0, 2366, 18, _escala_cenario, _escala_cenario, 0, c_white, 1);
}

// A-2 usa as próprias folhas da arte; elas deslizam para os lados ao destravar.
if (global.stage == 2 && global.segment == 2 && global.comms_door_open) {
    var _escala_com = 640 / 1672;
    var _abertura = clamp(global.comms_door_anim / 20, 0, 1);
    var _src_esquerda = 1294;
    var _src_meio = 1460;
    var _src_direita = 1585;
    var _src_topo = 338;
    var _src_base = 610;
    var _porta_x = 1726 + _src_esquerda * _escala_com;
    var _porta_y = 18 + _src_topo * _escala_com;
    var _porta_w = (_src_direita - _src_esquerda) * _escala_com;
    var _porta_h = (_src_base - _src_topo) * _escala_com;
    var _largura_folha = 1 - 0.82 * _abertura;

    // O vazio escuro fica dentro da moldura original, sem novo contorno.
    draw_set_color(make_color_rgb(18, 14, 20));
    draw_rectangle(_porta_x, _porta_y, _porta_x + _porta_w, _porta_y + _porta_h, false);
    // Cada folha gira em sua dobradiça e fica de perfil, revelando o vão.
    draw_sprite_part_ext(global.art.bg_comunicacoes, 0, _src_esquerda, _src_topo, _src_meio - _src_esquerda, _src_base - _src_topo, _porta_x, _porta_y, _escala_com * _largura_folha, _escala_com, c_white, 1);
    draw_sprite_part_ext(global.art.bg_comunicacoes, 0, _src_meio, _src_topo, _src_direita - _src_meio, _src_base - _src_topo, _porta_x + _porta_w - (_src_direita - _src_meio) * _escala_com * _largura_folha, _porta_y, _escala_com * _largura_folha, _escala_com, c_white, 1);
}

// Marcas brilhantes identificam abrigos reais contra as patrulhas.
var _desenhar_zona_segura = function(_x1, _x2) {
    draw_set_alpha(0.38);
    draw_set_color(global.p.tech);
    draw_rectangle(_x1, 288, _x2, 299, false);
    draw_set_alpha(1);
    draw_set_color(global.p.tech);
    draw_rectangle(_x1, 287, _x2, 289, false);
    draw_rectangle(_x1, 298, _x2, 300, false);
    for (var _marca = _x1 + 9; _marca < _x2 - 5; _marca += 18) {
        draw_triangle(_marca, 292, _marca + 8, 292, _marca + 4, 296, false);
    }
};
if (global.stage == 2 && global.segment == 1) {
    draw_set_color(global.p.alert);
    draw_rectangle(1280, 276, 1580, 278, false);
    _desenhar_zona_segura(1140, 1240);
    _desenhar_zona_segura(1375, 1465);
    _desenhar_zona_segura(1595, 1665);
}
if (global.stage == 3 && global.segment == 3) {
    draw_set_color(global.p.alert);
    draw_rectangle(2500, 276, 2790, 278, false);
    _desenhar_zona_segura(2400, 2470);
    _desenhar_zona_segura(2595, 2675);
    _desenhar_zona_segura(2820, 2895);
}

// A tranca luminosa integra o puzzle de César à porta da cela.
if (global.stage == 1 && global.segment == 0) {
    if (global.cell_door_open) {
        draw_set_color(global.p.black);
        draw_rectangle(64, 86, 169, 293, false);
        draw_set_color(global.p.metal);
        draw_rectangle(61, 86, 65, 293, false);
        draw_set_color(global.p.tech);
        draw_rectangle(166, 86, 169, 293, false);
        draw_rectangle(65, 289, 166, 293, false);
    }
    var _cor_tranca = global.solved_caesar ? global.p.tech : global.p.alert;
    if (global.solved_caesar) draw_set_alpha(0.55 + 0.35 * sin(current_time / 160));
    draw_set_color(_cor_tranca);
    draw_rectangle(178, 178, 191, 191, false);
    draw_rectangle(182, 170, 187, 178, false);
    draw_set_alpha(1);
}

// Guarda em rota fixa. Colisão fora dos abrigos devolve César ao checkpoint.
var _em_patrulha = ((global.stage == 2 && global.segment == 1) || (global.stage == 3 && global.segment == 3));
if (_em_patrulha && global.art.soldado >= 0) {
    draw_set_alpha(0.32);
    draw_set_color(global.p.black);
    draw_ellipse(global.guard_x - 22, 292, global.guard_x + 22, 300, false);
    draw_set_alpha(1);
    var _frame_guarda = 4 + (floor(current_time / 110) mod 8);
    var _escala_guarda = global.player_scale;
    var _direcao_guarda = (global.guard_dir == 0) ? 1 : global.guard_dir;
    draw_sprite_ext(global.art.soldado, _frame_guarda, global.guard_x, 298, _direcao_guarda * _escala_guarda, _escala_guarda, 0, c_white, 1);
    if (global.guard_alert_timer > 0) {
        draw_set_color(global.p.alert);
        draw_triangle(global.guard_x - 6, 72, global.guard_x + 6, 72, global.guard_x, 84, false);
    }
}

// A sombra ancora César ao piso que já faz parte da arte do ambiente.
var _andando = (global.game_state == "play") && (keyboard_check(ord("A")) || keyboard_check(ord("D")));
var _quadro_cesar = _andando ? 4 + (floor(current_time / 95) mod 8) : (floor(current_time / 340) mod 4);
var _escala_cesar = global.player_scale;
var _transicao_cesar = (global.game_state == "intro_transition");
var _alfa_cesar = _transicao_cesar ? clamp(global.intro_frame / 36, 0, 1) : 1;
var _mostrar_cesar = (global.game_state == "controls" || global.game_state == "intro_transition" || global.game_state == "play" || global.game_state == "dialog" || global.game_state == "pause" || global.game_state == "puzzle_caesar" || global.game_state == "puzzle_vigenere" || global.game_state == "puzzle_xor" || global.game_state == "xor_reveal");
if (_mostrar_cesar) {
    draw_set_alpha(0.34 * _alfa_cesar);
    draw_set_color(global.p.black);
    draw_ellipse(global.player_x - 22, 292, global.player_x + 22, 300, false);
    draw_set_alpha(1);
    if (global.art.cesar >= 0) {
        draw_sprite_ext(global.art.cesar, _quadro_cesar, global.player_x, global.player_y, global.facing * _escala_cesar, _escala_cesar, 0, c_white, _alfa_cesar);
    } else {
        var _fator_fallback = _escala_cesar / 0.1;
        draw_set_alpha(_alfa_cesar);
        draw_set_color(global.p.green);
        draw_rectangle(global.player_x - 7 * _fator_fallback, global.player_y - 30 * _fator_fallback, global.player_x + 7 * _fator_fallback, global.player_y - 4 * _fator_fallback, false);
        draw_set_color(global.p.concrete);
        draw_rectangle(global.player_x - 6 * _fator_fallback, global.player_y - 39 * _fator_fallback, global.player_x + 6 * _fator_fallback, global.player_y - 30 * _fator_fallback, false);
        draw_set_alpha(1);
    }
}

draw_set_alpha(1);
draw_set_color(c_white);
