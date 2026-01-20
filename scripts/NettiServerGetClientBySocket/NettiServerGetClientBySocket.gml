// Feather disable all
///
/// Get a client from it's socket ID.
///
/// @returns {Struct}

function NettiServerGetClientBySocket(_socketID)
{
	return __NettiClientGet(_socketID);
}