// Feather disable all

/// @ignore
function __NettiWarn(_string)
{
    if (NETTI_RUNNING_FROM_IDE)
    {
        show_error($" \nNetti:\n{_string}\n ", true);
    }
    else
    {
        show_debug_message($"nNetti: Warning! {_string}");
    }
}