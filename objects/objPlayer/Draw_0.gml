if (NettiProcessIsClient())
{
	draw_set_colour(c_red);
	draw_rectangle(x - 16, y - 16, x + 16, y + 16, false);
	draw_set_colour(c_white);
}
else if (NettiProcessIsServer())
{
	draw_set_colour(c_yellow);
	draw_rectangle(x - 16, y - 16, x + 16, y + 16, false);
	draw_set_colour(c_white);
}