// Feather disable all

/// @ignore
function __NettiEnsureInstance()
{
	if (!instance_exists(__NettiWorker))
	{
		instance_activate_object(__NettiWorker);		
		if (instance_exists(__NettiWorker))
		{
			__NettiWarn("`__NettiWorker` was deactivated. Please ensure that this object instance is never deactivated.");
		}
		else
		{
			instance_create_depth(0, 0, 0, __NettiWorker);
		}
	}
}