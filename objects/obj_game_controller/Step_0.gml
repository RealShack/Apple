
stage_timer++;

// spawn progresses.
spawn_delay = max(20, 60 - floor(stage_timer / 600));

spawn_chance = min(100, 80 + floor(stage_timer / 3600));

// beetles
beetle_weight = (stage_timer >= beetle_unlock_time) ? 15 : 0;

// spawn weights.
ant_weight = min(70, 40 + floor(stage_timer / 1800));
basic_weight = max(0, 100 - ant_weight - beetle_weight);

// Count enemies.
var enemy_count = instance_number(obj_basic_enemy)
                + instance_number(obj_ant)
                + instance_number(obj_beetle);

// Countdown spawn attempt.
spawn_timer--;

if (spawn_timer <= 0)
{
    if (enemy_count < max_enemies)
    {
        var spawn_roll = irandom(99);

        if (spawn_roll < spawn_chance)
        {
            var side = irandom(3);

            var spawn_x = 0;
            var spawn_y = 0;

            switch (side)
            {
                case 0:
                    spawn_x = irandom_range(0, 1920);
                    spawn_y = -50;
                    break;

                case 1:
                    spawn_x = 1970;
                    spawn_y = irandom_range(0, 1080);
                    break;

                case 2:
                    spawn_x = irandom_range(0, 1920);
                    spawn_y = 1130;
                    break;

                case 3:
                    spawn_x = -50;
                    spawn_y = irandom_range(0, 1080);
                    break;
            }

            // Select enemyspawn weights.
            var total_weight = ant_weight + basic_weight + beetle_weight;

            if (total_weight > 0)
            {
                var choice = irandom(total_weight - 1);

                if (choice < ant_weight)
                {
                    instance_create_layer(
                        spawn_x, spawn_y, "Instances", obj_ant
                    );
                }
                else if (choice < ant_weight + basic_weight)
                {
                    instance_create_layer(
                        spawn_x, spawn_y, "Instances", obj_basic_enemy
                    );
                }
                else if (instance_number(obj_beetle) < max_beetles)
                {
                    instance_create_layer(
                        spawn_x, spawn_y, "Instances", obj_beetle
                    );
                }
            }
        }
    }

    // Reset Spawn T
    spawn_timer = spawn_delay;
}
// WASP SPAWNING SYSTEM

// Only start spawning wasps after the unlock time.
if (stage_timer >= wasp_unlock_time)
{
    wasp_spawn_timer--;

    if (wasp_spawn_timer <= 0)
    {
        // Check the maximum number of active wasps.
        if (instance_number(obj_wasp) < max_wasps)
        {
            // Choose a random edge.
            var wasp_side = irandom(3);

            var wasp_x = 0;
            var wasp_y = 0;

            switch (wasp_side)
            {
                case 0:
                    wasp_x = irandom_range(0, 1920);
                    wasp_y = -50;
                    break;

                case 1:
                    wasp_x = 1970;
                    wasp_y = irandom_range(0, 1080);
                    break;

                case 2:
                    wasp_x = irandom_range(0, 1920);
                    wasp_y = 1130;
                    break;

                case 3:
                    wasp_x = -50;
                    wasp_y = irandom_range(0, 1080);
                    break;
            }

            // Spawn the wasp.
            instance_create_layer(
                wasp_x,
                wasp_y,
                "Instances",
                obj_wasp
            );
        }

        // Wait 5 seconds before another spawn attempt.
        wasp_spawn_timer = wasp_spawn_delay;
    }
}