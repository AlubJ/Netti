// Feather disable all
///
/// End the Netti data being transferred to the endpoint. This will finalize the data being sent.
///
/// @param {Id.Buffer} buffer The buffer to write to. The buffer must be empty and be of type `buffer_grow`.
///
/// @returns {Undefined}

function NettiDataWriteEnd(_buffer)
{
	// Check if the data is wanting to be compressed or not
	if (buffer_peek(_buffer, 0x06, buffer_u8) & _NETTI_HEADER_FLAGS.COMPRESSED)
	{
		var _compressionBuffer = buffer_create(buffer_get_size(_buffer) - 0x0C, buffer_fixed, 1);
		buffer_copy(_buffer, 0x0C, buffer_get_size(_compressionBuffer), _compressionBuffer, 0);
		
		var _compressedBuffer = buffer_compress(_compressionBuffer, 0, buffer_get_size(_compressionBuffer));
		
		buffer_copy(_compressedBuffer, 0, buffer_get_size(_compressedBuffer), _buffer, 0x0C);
		
		buffer_resize(_buffer, buffer_get_size(_compressedBuffer) + 0x0C);
		
		buffer_delete(_compressionBuffer);
		buffer_delete(_compressedBuffer);
	}
	
	buffer_poke(_buffer, 0x08, buffer_u32, buffer_get_size(_buffer) - 0x0C);
}