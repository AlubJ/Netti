// Feather disable all
///
/// Get the Netti data type from the buffer.
///
/// @param {Id.Buffer} buffer The buffer to check the type of.
///
/// @returns {Enum._NETTI_TYPE}

function NettiDataGetType(_buffer)
{
	return buffer_peek(_buffer, 0x07, buffer_u8);
}