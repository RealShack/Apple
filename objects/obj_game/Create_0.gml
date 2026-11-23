surface_resize(application_surface, 1920, 1080);

var cam = view_camera[0];

if (cam != -1)
{
    camera_set_view_size(cam, 1920, 1080);
}

window_set_size(1920, 1080);
window_center();