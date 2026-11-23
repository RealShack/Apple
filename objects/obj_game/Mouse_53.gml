// Find an enemy underneath the mouse.
var enemy = instance_position(mouse_x, mouse_y, obj_basic_enemy);

if (enemy == noone)
{
    enemy = instance_position(mouse_x, mouse_y, obj_ant);
}

if (enemy == noone)
{
    enemy = instance_position(mouse_x, mouse_y, obj_beetle);
}

if (enemy == noone)
{
    enemy = instance_position(mouse_x, mouse_y, obj_wasp);
}

if (enemy != noone)
{
    with (enemy)
    {
        event_user(0);
    }
}