if (NettiProcessIsClient() && NettiClientGetStatus() == _NETTI_STATUS.CONNECTED)
{
	x += (keyboard_check(vk_right) - keyboard_check(vk_left)) * 3;
	y += (keyboard_check(vk_down) - keyboard_check(vk_up)) * 3;
	
	if (x != xprevious || y != yprevious)
	{
		NettiClientSendData({x: x, y: y});
	}
}
else if (NettiProcessIsServer())
{
	var _data = NettiClientsGetClientBySocket(1);
	if (variable_struct_exists(_data, "x"))
	{
		x = _data.x;
		y = _data.y;
	}
}