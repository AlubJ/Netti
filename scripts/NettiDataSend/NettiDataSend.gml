// Feather disable all
///
/// Begin the Netti data being transferred to the endpoint. This will build a header for validation on the target.
///
/// @param {Real} socket The socket ID to send the data to.
/// @param {Id.Buffer} buffer The buffer to send.
///
/// @returns {Undefined}

function NettiDataSend(_socket, _buffer)
{
	network_send_raw(_socket, _buffer, buffer_get_size(_buffer));
}