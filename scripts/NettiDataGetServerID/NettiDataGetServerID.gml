// Feather disable all
///
/// Get the server ID from Netti data.
///
/// @param {Id.Buffer} buffer The buffer to get the data from.
///
/// @returns {Real}

function NettiDataGetServerID(_buffer)
{
	return buffer_peek(_buffer, 0x00, buffer_u32);
}