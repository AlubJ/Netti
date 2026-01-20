// Feather disable all

/// @ignore
function __NettiAsyncClient(_data)
{
	var _type = _data[? "type"];
	
	if (_type == network_type_non_blocking_connect)
	{
		if (_data[? "succeeded"] == 0)
		{
			__NettiError("Connection to server failed");
			return;
		}
		else
		{
			time_source_start(__NettiSystem().__ping);
		}
	}
	
	if (_type == network_type_data)
	{
		var _buffer = _data[? "buffer"];
		var _dataType = NettiDataGetType(_buffer);
		
		switch (_dataType)
		{
			case _NETTI_TYPE.HANDSHAKE:
				// We don't do any validation of the handshake
				var _dataBuffer = NettiDataGetData(_buffer);
				
				// Set the server ID
				__NettiSystem().__serverID = NettiDataGetServerID(_buffer);
				
				// Get clientID
				__NettiSystem().__client.__clientID = buffer_read(_dataBuffer, buffer_string);
				
				// Set client to connected
				__NettiSystem().__client.__status = _NETTI_STATUS.CONNECTED;
				
				// Delete buffer
				buffer_delete(_dataBuffer);
				
				break;
			
			default:
				if (!variable_struct_exists(__NettiSystem().__clientHandlerFunctions, _dataType))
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
				
				__NettiSystem().__clientHandlerFunctions[$ _dataType](_dataBuffer);
				
				buffer_delete(_dataBuffer);
				
				break;
		}
	}
}