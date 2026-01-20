// Feather disable
///
/// Broadcast a message to all connected clients.
///
/// @param {Struct} struct The struct to broadcast. This struct will be encoded to NIF format.
/// @param {Enum._NETTI_TYPE} type The type of data being broadcasted.
/// @param {Bool} [compressed] Whether to compressed the data being sent. (optional, default: false)

function NettiServerBroadcast(_struct, _type, _compressed = false)
{
	var _clients = __NettiSystem().__clients;
	var _clientNames = variable_struct_get_names(_clients);
	
	var _buffer = buffer_create(1, buffer_grow, 1);
	
	NettiDataWriteBegin(_buffer, _type, _compressed);
	NIFWriteBuffer(_buffer, _struct);
	NettiDataWriteEnd(_buffer);
	
	var _i = 0;
	repeat (array_length(_clientNames))
	{
		NettiDataSend(_clients[$ _clientNames[_i]].socketID, _buffer);
		
		++_i;
	}
		
	buffer_delete(_buffer);
}