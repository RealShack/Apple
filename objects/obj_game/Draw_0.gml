var apple = instance_find(obj_apple, 0);

if (apple != noone)
{
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);

    draw_text(40, 40, "Apple HP: " + string(apple.hp) + " / " + string(apple.max_hp));
}