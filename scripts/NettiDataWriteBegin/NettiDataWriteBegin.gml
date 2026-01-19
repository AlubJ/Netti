// Feather disable all
///
/// Begin the Netti data being transferred to the endpoint. This will build a header for validation on the target.
///
/// @param {Id.Buffer} buffer The buffer to write to. The buffer must be empty and be of type `buffer_grow`.
/// @param {Enum._NETTI_TYPE} type The type of data.
/// @param {Bool} [compressed] Whether the buffer should be compressed or not. (optional, default: false)
///
/// @returns {Undefined}

function NettiDataWriteBegin(_buffer, _type, _compressed = false)
{
	__NettiHeaderBuild(_buffer, _type, _compressed);
}