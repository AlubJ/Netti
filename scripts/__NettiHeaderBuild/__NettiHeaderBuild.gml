// Feather disable all

/// @ignore
function __NettiHeaderBuild(_buffer, _type, _compressed = false)
{
	// The server ID for validation
	buffer_write(_buffer, buffer_u32, __NettiSystem().__serverID);
	
	var _flags = 0;
	if (_compressed) _flags |= _NETTI_HEADER_FLAGS.COMPRESSED;
	
	// Write header information
	buffer_write(_buffer, buffer_u16, 0);
	buffer_write(_buffer, buffer_u8, _flags);
	buffer_write(_buffer, buffer_u8, _type);
	
	// Write payload size
	buffer_write(_buffer, buffer_u32, 0);
}