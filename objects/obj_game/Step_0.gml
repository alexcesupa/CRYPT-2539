/// Entrada, movimentacao, puzzles, checkpoints e transicoes.
var _confirma = keyboard_check_pressed(ord("E")) || keyboard_check_pressed(vk_enter) || keyboard_check_pressed(vk_space);
var _esquerda = keyboard_check_pressed(vk_left);
var _direita = keyboard_check_pressed(vk_right);
var _cima = keyboard_check_pressed(vk_up);
var _baixo = keyboard_check_pressed(vk_down);
var _esc = keyboard_check_pressed(vk_escape);

if (global.phase_fade > 0) global.phase_fade--;
if (global.comms_door_open && global.comms_door_anim < 20) global.comms_door_anim++;

if (global.game_state == "intro") {
    global.intro_frame++;
    if (global.intro_fading) {
        global.intro_alpha = max(0, global.intro_alpha - 0.08);
        if (global.intro_alpha <= 0) {
            if (global.intro_next_slide >= 5) {
                global.game_state = "intro_transition";
                global.intro_frame = 0;
            } else {
                global.intro_slide = global.intro_next_slide;
                global.intro_next_slide = -1;
                global.intro_frame = 0;
                global.intro_fading = false;
            }
        }
    } else {
        global.intro_alpha = min(1, global.intro_alpha + 0.08);
        if (_esc) {
            global.intro_next_slide = 5;
            global.intro_fading = true;
        } else if (global.intro_frame >= 18 && _confirma) {
            global.intro_next_slide = global.intro_slide + 1;
            global.intro_fading = true;
        }
    }
}
else if (global.game_state == "intro_transition") {
    global.intro_frame++;
    if (global.intro_frame >= 36) {
        global.game_state = "controls";
        global.intro_frame = 0;
    }
}
else if (global.game_state == "menu") {
    global.menu_fade = min(1, global.menu_fade + 0.035);
    if (_confirma) {
        global.stage = 1;
        global.segment = 0;
        global.player_x = 250;
        global.checkpoint_x = 250;
        global.camera_x = 0;
        global.phase_fade = 0;
        global.caesar_shift = 0;
        global.vig_key = "LUZLUZ";
        global.vig_selected = 0;
        global.xor_key = 42;
        global.xor_step = 0;
        global.xor_key_used = 42;
        global.xor_cipher_a = 0;
        global.xor_cipher_b = 0;
        global.xor_reveal_timer = 0;
        global.solved_caesar = false;
        global.cell_door_open = false;
        global.solved_vigenere = false;
        global.solved_xor = false;
        global.comms_door_open = false;
        global.comms_door_anim = 0;
        global.guard_x = 1390;
        global.guard_dir = 1;
        global.guard_alert_timer = 0;
        global.guard_cooldown = 0;
        global.notice_timer = 0;
        global.notice_text = "";
        global.intro_slide = 0;
        global.intro_frame = 0;
        global.intro_alpha = 0;
        global.intro_fading = false;
        global.intro_next_slide = -1;
        global.ending_started = false;
        global.ending_fade = 0;
        global.ending_timer = 0;
        global.game_state = "intro";
    } else if (keyboard_check_pressed(ord("C"))) {
        global.game_state = "credits";
    }
}
else if (global.game_state == "controls") {
    if (_confirma) {
        start_dialog([
            "Onde estou?...",
            "A última coisa de que me lembro é da batalha.",
            "Parece que fui capturado.",
            "Preciso encontrar uma maneira de sair daqui."
        ], "play");
    }
}
else if (global.game_state == "credits") {
    if (_esc || _confirma) global.game_state = "menu";
}
else if (global.game_state == "pause") {
    if (_esc || _confirma) global.game_state = global.resume_state;
    else if (keyboard_check_pressed(ord("C"))) global.game_state = "credits";
    else if (keyboard_check_pressed(ord("Q"))) global.game_state = "menu";
}
else if (global.game_state == "dialog") {
    var _fala = global.dialog_lines[global.dialog_index];
    global.dialog_tick++;
    if (global.dialog_tick >= 2 && global.dialog_chars < string_length(_fala)) {
        global.dialog_chars++;
        global.dialog_tick = 0;
    }
    if (_confirma) {
        if (global.dialog_chars < string_length(_fala)) {
            global.dialog_chars = string_length(_fala);
        } else if (global.dialog_index < array_length(global.dialog_lines) - 1) {
            global.dialog_index++;
            global.dialog_chars = 0;
            global.dialog_tick = 0;
        } else {
            global.game_state = global.dialog_return;
        }
    }
}
else if (global.game_state == "play") {
    if (_esc) {
        global.resume_state = "play";
        global.game_state = "pause";
    } else {
        var _movimento = keyboard_check(ord("D")) - keyboard_check(ord("A"));
        if (_movimento != 0) {
            global.player_x += _movimento * global.player_speed;
            global.facing = sign(_movimento);
        }

        // Colisão horizontal contra paredes e portas fechadas de cada ambiente.
        // O jogador não atravessa um limite por caminhar; só a interação faz a transição.
        var _limite_esquerdo = 24;
        var _limite_direito = 2982;
        if (global.stage == 1 && global.segment == 0) {
            // César pode chegar à frente da porta, mas não atravessá-la andando.
            _limite_esquerdo = 198;
            _limite_direito = 1030;
        } else if (global.stage == 2 && global.segment == 1) {
            _limite_esquerdo = 1134;
            _limite_direito = 1716;
        } else if (global.stage == 2 && global.segment == 2) {
            _limite_esquerdo = 1780;
            _limite_direito = 2210;
        } else if (global.stage == 3 && global.segment == 3) {
            _limite_esquerdo = 2414;
            _limite_direito = 2867;
        }
        global.player_x = clamp(global.player_x, _limite_esquerdo, _limite_direito);

        if (global.notice_timer > 0) global.notice_timer--;
        if (global.guard_cooldown > 0) global.guard_cooldown--;
        if (global.guard_alert_timer > 0) global.guard_alert_timer--;

        // Duas rotas de patrulha simples e previsíveis; as marcas ciano são zonas seguras.
        var _em_patrol = ((global.stage == 2 && global.segment == 1) || (global.stage == 3 && global.segment == 3));
        var _zona_segura = false;
        var _patrulha_min = 0;
        var _patrulha_max = 0;
        if (global.stage == 2 && global.segment == 1) {
            _zona_segura = (global.player_x >= 1140 && global.player_x <= 1240)
                || (global.player_x >= 1375 && global.player_x <= 1465)
                || (global.player_x >= 1595 && global.player_x <= 1665);
            _patrulha_min = 1280;
            _patrulha_max = 1580;
        } else if (global.stage == 3 && global.segment == 3) {
            _zona_segura = (global.player_x >= 2400 && global.player_x <= 2470)
                || (global.player_x >= 2595 && global.player_x <= 2675)
                || (global.player_x >= 2820 && global.player_x <= 2895);
            _patrulha_min = 2500;
            _patrulha_max = 2790;
        }
        if (_em_patrol) {
            global.guard_x += global.guard_dir * 1.15;
            if (global.guard_x >= _patrulha_max) {
                global.guard_x = _patrulha_max;
                global.guard_dir = -1;
            } else if (global.guard_x <= _patrulha_min) {
                global.guard_x = _patrulha_min;
                global.guard_dir = 1;
            }
            if (!_zona_segura && abs(global.player_x - global.guard_x) < 132) {
                global.guard_alert_timer = 28;
                global.notice_timer = max(global.notice_timer, 28);
                global.notice_text = "PATRULHA PRÓXIMA  //  BUSQUE A ZONA CIANO";
            }
            if (!_zona_segura && global.guard_cooldown <= 0 && abs(global.player_x - global.guard_x) < 48) {
                global.player_x = global.checkpoint_x;
                global.guard_cooldown = 100;
                global.guard_alert_timer = 0;
                global.notice_timer = 120;
                global.notice_text = "SENTINELA DETECTOU CÉSAR  //  CHECKPOINT";
            }
        }

        // O corredor termina na borda da arte; a passagem seguinte é automática.
        if (global.stage == 2 && global.segment == 1 && global.player_x >= 1705) {
            global.segment = 2;
            global.player_x = 1790;
            global.checkpoint_x = 1790;
            global.guard_alert_timer = 0;
            global.guard_cooldown = 0;
            global.notice_timer = 0;
            global.phase_fade = 36;
        }

        if (_confirma) {
            var _porta_cela_x = 184;
            var _porta_comunicacoes_x = 2290;
            if (global.stage == 1 && global.segment == 0 && abs(global.player_x - _porta_cela_x) < 76) {
                if (!global.solved_caesar) {
                    // O puzzle abre na tranca da porta; nenhum computador é usado na cela.
                    global.game_state = "puzzle_caesar";
                } else if (!global.cell_door_open) {
                    global.cell_door_open = true;
                    global.notice_timer = 100;
                    global.notice_text = "CIFRA VALIDADA  //  TRAVA DA CELA LIBERADA";
                } else {
                    // A segunda interação fecha a porta da cela atrás de César e inicia o corredor.
                    global.stage = 2;
                    global.segment = 1;
                    global.player_x = 1150;
                    global.checkpoint_x = 1150;
                    global.guard_x = 1450;
                    global.guard_dir = 1;
                    global.guard_alert_timer = 0;
                    global.guard_cooldown = 0;
                    global.phase_fade = 36;
                    start_dialog([
                        "FASE 2 // CORREDOR DE ACESSO",
                        "A cela fica isolada atrás de César. Uma sentinela percorre o corredor em rota fixa.",
                        "As faixas ciano marcam abrigos seguros. Aguarde a patrulha passar para avançar.",
                        "O corredor termina na sala de comunicações; siga até o fim."
                    ], "play");
                }
            } else if (global.stage == 2 && global.segment == 2 && abs(global.player_x - _porta_comunicacoes_x) < 82) {
                if (!global.solved_vigenere) {
                    start_dialog([
                        "A porta para o armazém segue selada.",
                        "Decifre o fragmento no terminal de comunicações para liberar a trava."
                    ], "play");
                } else if (!global.comms_door_open) {
                    global.comms_door_open = true;
                    global.comms_door_anim = 0;
                    global.notice_timer = 100;
                    global.notice_text = "CIFRA VALIDADA  //  PORTA A-2 ABRINDO";
                } else {
                    if (global.comms_door_anim >= 20) {
                        // A segunda interação atravessa a A-2 já aberta.
                        global.stage = 3;
                        global.segment = 3;
                        global.player_x = 2414;
                        global.checkpoint_x = 2414;
                        global.phase_fade = 36;
                        global.guard_x = 2650;
                        global.guard_dir = -1;
                        global.guard_alert_timer = 0;
                        global.guard_cooldown = 0;
                        start_dialog([
                            "FASE 3 // ARMAZÉM MILITAR",
                            "O canal está aberto, mas a mensagem final segue protegida.",
                            "Uma sentinela percorre o armazém em rota fixa; use as faixas ciano como abrigo.",
                            "O terminal compara os bits da mensagem com os bits de uma chave."
                        ], "play");
                    }
                }
            } else if (global.stage == 2 && global.segment == 2 && abs(global.player_x - 2050) < 76) {
                global.game_state = "puzzle_vigenere";
            } else if (global.stage == 3 && global.segment == 3 && abs(global.player_x - 2750) < 76) {
                global.game_state = "puzzle_xor";
            }
        }

    }
}
else if (global.game_state == "puzzle_caesar") {
    if (_esc) {
        global.resume_state = "puzzle_caesar";
        global.game_state = "pause";
    } else {
        if (_esquerda) global.caesar_shift = (global.caesar_shift + 25) mod 26;
        if (_direita) global.caesar_shift = (global.caesar_shift + 1) mod 26;
        if (_confirma) {
            var _saida_cesar = crypto_caesar_decode("OLEHUGDGH", global.caesar_shift);
            if (_saida_cesar == "LIBERDADE") {
                global.solved_caesar = true;
                global.game_state = "play";
                start_dialog([
                    "A tranca aceitou a mensagem. Cada letra percorreu o mesmo número de passos.",
                    "Um passo no alfabeto transforma A em B. Depois do Z, o caminho recomeça no A.",
                    "Na cifra de César, esse movimento igual é aplicado a todas as letras."
                ], "play");
            }
        }
    }
}
else if (global.game_state == "puzzle_vigenere") {
    if (_esc) {
        global.resume_state = "puzzle_vigenere";
        global.game_state = "pause";
    } else {
        if (_esquerda) global.vig_selected = (global.vig_selected + 5) mod 6;
        if (_direita) global.vig_selected = (global.vig_selected + 1) mod 6;
        var _chave_atual = string_char_at(global.vig_key, global.vig_selected + 1);
        var _indice_letra = crypto_letter_index(_chave_atual);
        if (_cima) global.vig_key = crypto_vigenere_replace(global.vig_key, global.vig_selected, crypto_letter(_indice_letra + 1));
        if (_baixo) global.vig_key = crypto_vigenere_replace(global.vig_key, global.vig_selected, crypto_letter(_indice_letra - 1));
        if (_confirma) {
            var _saida_vig = crypto_vigenere_decrypt(global.vig_cipher, global.vig_key);
            if (_saida_vig == global.vig_expected) {
                global.solved_vigenere = true;
                global.checkpoint_x = global.player_x;
                global.game_state = "play";
                start_dialog([
                    "A mensagem foi recuperada. Cada letra da chave deu um passo diferente.",
                    "A palavra-chave se repete até cobrir toda a mensagem.",
                    "Em César, todas as letras andam o mesmo tanto; aqui, o passo pode mudar a cada posição.",
                    "O registro tinha uma pequena alteração no fluxo recebido."
                ], "play");
            }
        }
    }
}
else if (global.game_state == "puzzle_xor") {
    if (_esc) {
        global.resume_state = "puzzle_xor";
        global.game_state = "pause";
    } else {
        // A chave pode ser escolhida antes de cifrar; a segunda etapa reutiliza a mesma.
        if (global.xor_step == 0) {
            if (_esquerda) global.xor_key = max(0, global.xor_key - 1);
            if (_direita) global.xor_key = min(127, global.xor_key + 1);
        }
        if (_confirma) {
            if (global.xor_step == 0) {
                global.xor_key_used = global.xor_key;
                global.xor_cipher_a = crypto_xor_byte(79, global.xor_key_used);
                global.xor_cipher_b = crypto_xor_byte(75, global.xor_key_used);
                global.xor_step = 1;
            } else if (global.xor_step == 1) {
                var _recuperado_a = crypto_xor_byte(global.xor_cipher_a, global.xor_key_used);
                var _recuperado_b = crypto_xor_byte(global.xor_cipher_b, global.xor_key_used);
                if (_recuperado_a == 79 && _recuperado_b == 75) {
                    global.xor_step = 2;
                    global.solved_xor = true;
                    global.checkpoint_x = global.player_x;
                    global.ending_started = true;
                    global.xor_reveal_timer = 36;
                    global.game_state = "xor_reveal";
                }
            } else {
                global.game_state = "play";
            }
        }
    }
}
else if (global.game_state == "xor_reveal") {
    // Deixa o jogador observar os bits recuperados antes do contato de rádio.
    global.xor_reveal_timer--;
    if (global.xor_reveal_timer <= 0) {
        start_dialog([
            "César: Base, aqui é César. Conseguem me ouvir?",
            "Base: César? Pensávamos que você estivesse desaparecido.",
            "César: Estou vivo. Consegui estabelecer contato.",
            "Base: Recebido, César. Vamos trazer você de volta."
        ], "ending_fade");
    }
}
else if (global.game_state == "ending_fade") {
    global.ending_fade = min(90, global.ending_fade + 1);
    if (global.ending_fade >= 90) {
        global.ending_timer = 0;
        global.game_state = "ending";
    }
}
else if (global.game_state == "ending") {
    // A tela final permanece até o jogador confirmar explicitamente com Enter.
    if (keyboard_check_pressed(vk_enter)) global.game_state = "credits";
}

// A câmera respeita o ambiente ativo e não mostra áreas pretas fora da arte.
var _camera_min = 0;
var _camera_max = 446;
if (global.stage == 2 && global.segment == 1) {
    _camera_min = 1086;
    _camera_max = 1086;
} else if (global.stage == 2 && global.segment == 2) {
    _camera_min = 1726;
    _camera_max = 1726;
} else if (global.stage == 3 && global.segment == 3) {
    _camera_min = 2366;
    _camera_max = 2366;
}
var _camera_destino = clamp(global.player_x - 214, _camera_min, _camera_max);
global.camera_x = lerp(global.camera_x, _camera_destino, 0.13);
camera_set_view_pos(view_camera[0], global.camera_x, 0);
