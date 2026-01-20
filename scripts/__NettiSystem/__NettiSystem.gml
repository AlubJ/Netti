// Feather disable all

__NettiSystem();

/// @ignore
function __NettiSystem()
{
	static _system = undefined;
	if (_system != undefined) return _system;
	
	_system = {  };
	with (_system)
	{
		__NettiTrace("Welcome to Netti by Alun Jones. v" + NETTI_VERSION + " - " + NETTI_DATE);
		
		// Make sure that we only have one of these enabled at a time
		__processIsServer = false;
		__processIsClient = false;
		
		// The server ID used for validation
		__serverID = undefined;
		
		// Server data
		__server = {
			__serverID: undefined,
			__port: undefined,
			__type: undefined,
			__maxClients: undefined,
			
			__status: undefined,
		};
		
		// Client data
		__client = {
			__socket: undefined,
			__socketType: undefined,
			__connectionURL: undefined,
			__connectionPort: undefined,
			__serverPing: undefined,
			
			__clientID: undefined,
			
			__status: undefined,
		};
		
		// Connected clients
		__clients = {  };
		
		// Handler functions
		__serverHandlerFunctions = {  };
		__clientHandlerFunctions = {  };
		
		// Add some handlers
		// Ping handlers
		NettiSetClientHandler(_NETTI_TYPE.PING_SERVER, __NettiHandlerClientPingRelay);
		NettiSetClientHandler(_NETTI_TYPE.PING_CLIENT, __NettiHandlerClientPing);
		NettiSetServerHandler(_NETTI_TYPE.PING_CLIENT, __NettiHandlerServerPingRelay);
		NettiSetServerHandler(_NETTI_TYPE.PING_SERVER, __NettiHandlerServerPing);
		
		// Client Registration
		NettiSetClientHandler(_NETTI_TYPE.REGISTER_CLIENT, __NettiHandlerClientRegisterClient);
		
		// Data handlers
		NettiSetServerHandler(_NETTI_TYPE.CLIENT_DATA, __NettiHandlerServerClientData);
		NettiSetClientHandler(_NETTI_TYPE.CLIENT_DATA, __NettiHandlerClientClientData);
		
		// Create worker
		__NettiEnsureInstance();
		
		// Create early destruction detection timesource, essentially a "keep alive" to make sure the worker exists at all times
		time_source_start(time_source_create(time_source_global, 1, time_source_units_frames, function()
		{
			__NettiEnsureInstance();
		}, [], -1));
		
		// Send ping
		__ping = time_source_create(time_source_global, NETTI_PING_FREQUENCY, time_source_units_seconds, function ()
		{
			__NettiSendPing();
		}, [], -1);
	};
	
	return _system;
}