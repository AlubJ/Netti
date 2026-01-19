// Feather disable all
///
/// Return the current state of the client.
///
/// @returns {Enum._NETTI_STATUS}

function NettiClientGetStatus()
{
	return __NettiSystem().__client.__status;
}