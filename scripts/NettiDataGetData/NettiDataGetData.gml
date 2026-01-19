// Feather disable all
///
/// Get the Netti data from the buffer.
///
/// @param {Id.Buffer} buffer The buffer to get the data from.
///
/// @returns {Id.Buffer}

function NettiDataGetData(_buffer)
{
	// Get data size
	var _dataSize = buffer_peek(_buffer, 0x08, buffer_u32);
	
	// Check if the data is compressed
	if (buffer_peek(_buffer, 0x06, buffer_u8) & _NETTI_HEADER_FLAGS.COMPRESSED)
	{
		var _compressedBuffer = buffer_create(_dataSize, buffer_fixed, 1);
		buffer_copy(_buffer, 0x0C, _dataSize, _compressedBuffer, 0);
		
		var _decompressedBuffer = buffer_decompress(_compressedBuffer);
		
		buffer_delete(_compressedBuffer);
		
		return _decompressedBuffer;
	}
	
	var _returnBuffer = buffer_create(_dataSize, buffer_fixed, 1);
	buffer_copy(_buffer, 0x0C, _dataSize, _returnBuffer, 0);
	
	return _returnBuffer;
}