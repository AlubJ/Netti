// Feather disable all

/// @ignore
function __NettiHandlerClientRegisterClient(_buffer)
{
	// Deserialize buffer
	var _struct = NIFReadBuffer(_buffer);
	
	// Get client
	__NettiServerAddClient(_struct);
}