// Feather disable
///
/// Broadcast a buffer to all connected clients and ignore specified clients.
///
/// @param {Buffer} struct The buffer to broadcast.
/// @param {Array} [ignoreClients] An array of clientIDs to ignore when broadcasting. (optional, default: [])

function NettiServerBroadcastBufferExt(_buffer, _ignoreClients = [  ])
{
	if (!is_array(_ignoreClients) && is_string(_ignoreClients))
	{
		_ignoreClients = [ _ignoreClients ];
	}
	
	var _clients = __NettiSystem().__clients;
	var _clientNames = variable_struct_get_names(_clients);

	var _i = 0;
	repeat (array_length(_clientNames))
	{
		if (!array_contains(_ignoreClients, _clients[$ _clientNames[_i]].clientID))
		{
			NettiDataSend(_clients[$ _clientNames[_i]].socketID, _buffer);
		}
		++_i;
	}
}