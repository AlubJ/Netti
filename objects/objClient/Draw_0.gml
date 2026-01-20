draw_text(16, 16, NettiClientGetStatus());
draw_text(16, 32, NettiClientGetPing());
draw_text(16, 48, json_stringify(__NettiSystem().__clients, true));