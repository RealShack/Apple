if (invincibility_timer <= 0 && hp > 0)
{
    hp = max(0, hp - 1);
    audio_play_sound(snd_apple_damage, 1, false);
    invincibility_timer = invincibility_duration;
}
switch (hp)
{
    case 9:
        sprite_index = spr_apple_9;
        break;

    case 8:
        sprite_index = spr_apple_8;
        break;

    case 7:
        sprite_index = spr_apple_7;
        break;

    case 6:
        sprite_index = spr_apple_6;
        break;

    case 5:
        sprite_index = spr_apple_5;
        break;

    case 4:
        sprite_index = spr_apple_4;
        break;

    case 3:
        sprite_index = spr_apple_3;
        break;

    case 2:
        sprite_index = spr_apple_2;
        break;

    case 1:
        sprite_index = spr_apple_1;
        break;
}
