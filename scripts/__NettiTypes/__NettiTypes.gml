// Feather disable all
///
/// Networking types to use for data interchanging.
///

enum _NETTI_TYPE
{
	// Built-in. Do not remove or change!
	HANDSHAKE		= 0x01,	// Used for handshaking between the client and server.
	PING_SERVER		= 0x02,	// Used to send a ping to and from the server.
	PING_CLIENT		= 0x03,	// Used to send a ping to and from the client.
	REGISTER_CLIENT	= 0x04,	// Used to register a client that's been sent from the server.
}