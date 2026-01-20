// Feather disable
///
/// Broadcast a buffer to all connected clients.
///
/// @param {Buffer} struct The buffer to broadcast.

function NettiServerBroadcastBuffer(_buffer)
{
	var _clients = __NettiSystem().__clients;
	var _clientNames = variable_struct_get_names(_clients);

	var _i = 0;
	repeat (array_length(_clientNames))
	{
		NettiDataSend(_clients[$ _clientNames[_i]].socketID, _buffer);
		++_i;
	}
}