apple = instance_find(obj_apple, 0);

if (apple == noone)
{
    instance_destroy();
}

else
{

    orbit_radius = point_distance(x, y, apple.x, apple.y);
    orbit_angle = point_direction(apple.x, apple.y, x, y);
    orbit_speed = 1.5;
	orbit_direction = choose(-1, 1);
    inward_speed = 1.5;

    hp = 1;
    damage = 1;
    death_timer = -1;
}