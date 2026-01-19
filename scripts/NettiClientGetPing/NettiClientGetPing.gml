// Feather disable all
///
/// Return the current ping to the server.
///
/// @returns {Real} Returns the ping in milliseconds or `undefined` if a ping hasn't been sent yet.

function NettiClientGetPing()
{
	return __NettiSystem().__client.__serverPing;
}