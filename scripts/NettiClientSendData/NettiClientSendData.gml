// Feather disable all
///
///	Send general data to the server.
///
/// @param {Struct} data The data to be sent.

function NettiClientSendData(_struct)
{
	var _buffer = buffer_create(1, buffer_grow, 1);
		
	NettiDataWriteBegin(_buffer, _NETTI_TYPE.CLIENT_DATA, true);
	
	_struct[$ "clientID"] = __NettiSystem().__client.__clientID;
	
	NIFWriteBuffer(_buffer, _struct);
	
	NettiDataWriteEnd(_buffer);
	
	NettiDataSend(__NettiSystem().__client.__socket, _buffer);
	
	buffer_delete(_buffer);
}