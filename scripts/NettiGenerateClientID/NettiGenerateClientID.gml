// Feather disable all
///
///	Generate a randomized string to use as reference for a connected client.
///
/// @param {Real} [maxLength] The max allowed characters when generating an ID (optional, default: 10).
///
/// @returns {String}

function NettiGenerateClientID(_maxLength = 10)
{
	static _charSet = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-_";
	var _returnString = "";
	
	repeat (_maxLength)
	{
		_returnString += string_char_at(_charSet, irandom_range(1, string_length(_charSet)));
	}
	
	return _returnString;
}