/// Inicializacao do jogo, camera e dados das tres fases.
randomize();
display_set_gui_size(640, 360);
window_set_size(1280, 720);
window_center();
gpu_set_texfilter(false);

view_enabled = true;
view_visible[0] = true;
var _camera = camera_create_view(0, 0, 640, 360, 0, noone, 0, 0, 640, 360);
view_camera[0] = _camera;

global.p = {
    dark: make_color_rgb(16, 18, 24),
    concrete: make_color_rgb(39, 45, 56),
    metal: make_color_rgb(80, 92, 102),
    green: make_color_rgb(120, 131, 107),
    alert: make_color_rgb(198, 60, 70),
    tech: make_color_rgb(84, 214, 199),
    white: make_color_rgb(224, 231, 226),
    muted: make_color_rgb(150, 164, 166),
    black: make_color_rgb(8, 10, 14)
};

// O menu vem antes da introdução e da revelação da cela.
global.game_state = "menu";
global.intro_frame = 0;
global.intro_slide = 0;
global.intro_alpha = 0;
global.intro_fading = false;
global.intro_next_slide = -1;
global.menu_fade = 0;
global.resume_state = "play";
global.stage = 1;
// 0=cela, 1=corredor, 2=comunicações e 3=armazém.
global.segment = 0;
global.player_x = 250;
global.player_y = 298;
global.facing = 1;
global.camera_x = 0;
global.checkpoint_x = 250;
global.player_speed = 2.25;
// César e soldados usam folhas do mesmo tamanho; a escala os deixa com porte humano na cela.
global.player_scale = 0.40;
global.phase_fade = 0;
global.solved_caesar = false;
global.cell_door_open = false;
global.solved_vigenere = false;
global.solved_xor = false;
global.comms_door_open = false;
global.comms_door_anim = 0;
global.caesar_shift = 0;
global.vig_cipher = "NICSAN";
global.vig_expected = "CODIGO";
global.vig_key = "LUZLUZ";
global.vig_selected = 0;
global.xor_key = 42;
global.xor_step = 0;
global.xor_key_used = 42;
global.xor_cipher_a = 0;
global.xor_cipher_b = 0;
global.xor_reveal_timer = 0;
global.scan_cooldown = 0;
global.notice_timer = 0;
global.notice_text = "";
global.guard_x = 1390;
global.guard_dir = 1;
global.guard_alert_timer = 0;
global.guard_cooldown = 0;
global.dialog_lines = [];
global.dialog_index = 0;
global.dialog_chars = 0;
global.dialog_tick = 0;
global.dialog_return = "play";
global.dialog_header = "CÉSAR  //  REGISTRO DE CAMPO";
global.ending_started = false;
global.ending_fade = 0;
global.ending_timer = 0;

// Recursos de arte: substitua os PNGs dos sprites sem alterar a lógica do jogo.
global.art = {
    // Referências diretas mantêm os recursos no build e permitem trocar seus PNGs.
    bg_cela: spr_bg_cela,
    bg_corredor: spr_bg_corredor,
    bg_comunicacoes: spr_bg_comunicacoes,
    bg_armazem: spr_bg_armazem,
    bg_menu: spr_bg_menu,
    cesar: spr_cesar,
    soldado: spr_soldado,
    retrato: spr_retrato_cesar
};

start_dialog = function(_falas, _retorno) {
    global.dialog_lines = _falas;
    global.dialog_index = 0;
    global.dialog_chars = 0;
    global.dialog_tick = 0;
    global.dialog_return = _retorno;
    global.dialog_header = (_retorno == "ending_fade") ? "CANAL DE RÁDIO  //  BASE ALIADA" : "CÉSAR  //  REGISTRO DE CAMPO";
    global.game_state = "dialog";
};
