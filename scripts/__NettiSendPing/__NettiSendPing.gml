// Feather disable all

/// @ignore
function __NettiSendPing()
{
	if (__NettiSystem().__processIsServer)
	{
		__NettiServerSendPing();
	}
	else if (__NettiSystem().__processIsClient)
	{
		__NettiClientSendPing();
	}
}