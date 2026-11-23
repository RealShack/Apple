if (death_timer < 0)
{
    hp -= 1;

if (death_timer < 0)
{
    hp -= 1;

	var hit_sound = audio_play_sound(snd_hit, 1, false);

	audio_sound_pitch(hit_sound, random_range(0.85, 1.15));

    if (hp <= 0)
    {
        death_timer = 5;
    }
}

    if (hp <= 0)
    {
        death_timer = 5;
    }
}