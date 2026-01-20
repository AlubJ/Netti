// Feather disable all

/// @ignore
function __NettiAsyncServer(_data)
{
	var _type = _data[? "type"];
	
	if (_type == network_type_connect)
	{
		var _socket = real(_data[? "socket"]);
		
		var _client = __NettiServerCreateClient(_socket);
		__NettiServerAddClient(_client);
		
		// The webserver protocol automatically does a handshake but it can't hurt to do another handshake of our own
		__NettiServerSendHandshake(_client);
		
		// Broadcast client
		NettiServerBroadcast(_client, _NETTI_TYPE.REGISTER_CLIENT, true);
	}
	
	if (_type == network_type_data)
	{
		var _buffer = _data[? "buffer"];
		
		var _dataType = NettiDataGetType(_buffer);
		
		switch (_dataType)
		{
			default:
				if (!variable_struct_exists(__NettiSystem().__serverHandlerFunctions, _dataType))
				{
					__NettiTrace("Client handler for type " + string(_dataType) + " could not be found, skipping packet.");
					break;
				}
				
				if (NETTI_VALIDATE_PACKETS && !NettiDataValidate(_buffer))
				{
					__NettiTrace("Packet recieved could not be validated, skipping packet.");
					break;
				}
				
				var _dataBuffer = NettiDataGetData(_buffer);
				
				__NettiSystem().__serverHandlerFunctions[$ _dataType](_dataBuffer);
				
				buffer_delete(_dataBuffer);
				
				break;
		}
	}
}