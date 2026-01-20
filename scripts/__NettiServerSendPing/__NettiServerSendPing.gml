// Feather disable all

/// @ignore
function __NettiServerSendPing()
{
	var _clients = __NettiSystem().__clients;
	var _clientNames = variable_struct_get_names(_clients);
	
	var _buffer = buffer_create(1, buffer_grow, 1);
	
	NettiDataWriteBegin(_buffer, _NETTI_TYPE.PING_SERVER, false);
	buffer_write(_buffer, buffer_f64, current_time);
	NettiDataWriteEnd(_buffer);
	
	var _i = 0;
	repeat (array_length(_clientNames))
	{
		NettiDataSend(_clients[$ _clientNames[_i]].socketID, _buffer);
		++_i;
	}
	
	buffer_delete(_buffer);
}