// Feather disable all
///
/// Validate the data being recieved.
///
/// @param {Id.Buffer} buffer The buffer to validate
///
/// @returns {Bool}

function NettiDataValidate(_buffer)
{
	var _serverID = buffer_read(_buffer, buffer_u32);
	return _serverID == __NettiSystem().__serverID;
}