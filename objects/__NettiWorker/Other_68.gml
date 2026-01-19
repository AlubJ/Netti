// Feather disable all

var _data = async_load;

if (__NettiSystem().__processIsServer)
{
	__NettiAsyncServer(_data);
}

if (__NettiSystem().__processIsClient)
{
	__NettiAsyncClient(_data);
}