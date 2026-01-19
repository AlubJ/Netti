// Feather disable all
///
///	Add a callback handler for a specific Netti datatype.
///
/// @param {Enum._NETTI_TYPE} type The type for the function.
/// @param {Function} function The function.

function NettiSetClientHandler(_type, _function)
{
	__NettiSystem().__clientHandlerFunctions[$ _type] = _function;
}