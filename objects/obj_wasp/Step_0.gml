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
    var old_x = x;
    var old_y = y;

    orbit_angle += orbit_speed * orbit_direction;

    orbit_radius -= inward_speed;

    x = apple.x + lengthdir_x(orbit_radius, orbit_angle);
    y = apple.y + lengthdir_y(orbit_radius, orbit_angle);

    image_angle = point_direction(old_x, old_y, x, y);
}