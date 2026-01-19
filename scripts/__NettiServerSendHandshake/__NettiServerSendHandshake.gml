// Feather disable all

/// @ignore
function __NettiServerSendHandshake(_client)
{
	var _buffer = buffer_create(1, buffer_grow, 1);
	
	NettiDataWriteBegin(_buffer, _NETTI_TYPE.HANDSHAKE, false);
	
	buffer_write(_buffer, buffer_string, _client.clientID);
	
	NettiDataWriteEnd(_buffer);
	
	NettiDataSend(_client.socketID, _buffer);
	
	buffer_delete(_buffer);
}