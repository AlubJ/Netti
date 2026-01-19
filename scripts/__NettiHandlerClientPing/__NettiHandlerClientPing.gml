// Feather disable all

/// @ignore
function __NettiHandlerClientPing(_buffer)
{
	// Get server time
	var _serverTime = buffer_read(_buffer, buffer_f64);
	__NettiSystem().__client.__serverPing = current_time - _serverTime;
}