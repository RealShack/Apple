
if (death_timer >= 0)
{
    death_timer--;
    image_alpha = max(0, death_timer / 5);

    if (death_timer <= 0)
    {
        instance_destroy();
    }
}
else if (apple != noone)
{
    direction = point_direction(x, y, apple.x, apple.y);
    image_angle = direction - 90;

    x += lengthdir_x(speed, direction);
    y += lengthdir_y(speed, direction);
}
