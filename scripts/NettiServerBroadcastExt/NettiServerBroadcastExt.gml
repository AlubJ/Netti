// Feather disable
///
/// Broadcast a message to all connected clients and ignore specified clients.
///
/// @param {Struct} struct The struct to broadcast. This struct will be encoded to NIF format.
/// @param {Enum._NETTI_TYPE} type The type of data being broadcasted.
/// @param {Bool} [compressed] Whether to compressed the data being sent. (optional, default: false)
/// @param {Array} [ignoreClients] An array of clientIDs to ignore when broadcasting. (optional, default: [])

function NettiServerBroadcastExt(_struct, _type, _compressed = false, _ignoreClients = [  ])
{
	if (!is_array(_ignoreClients) && is_string(_ignoreClients))
	{
		_ignoreClients = [ _ignoreClients ];
	}
	
	var _clients = __NettiSystem().__clients;
	var _clientNames = variable_struct_get_names(_clients);
	
	var _buffer = buffer_create(1, buffer_grow, 1);
	
	NettiDataWriteBegin(_buffer, _type, _compressed);
	NIFWriteBuffer(_buffer, _struct);
	NettiDataWriteEnd(_buffer);
	
	var _i = 0;
	repeat (array_length(_clientNames))
	{
		if (!array_contains(_ignoreClients, _clients[$ _clientNames[_i]].clientID))
		{
			NettiDataSend(_clients[$ _clientNames[_i]].socketID, _buffer);
		}
		++_i;
	}
		
	buffer_delete(_buffer);
}