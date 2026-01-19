// Feather disable all

/// @ignore
function __NettiTrace()
{
    var _string = "Netti: ";
    
    var _i = 0;
    repeat(argument_count)
    {
        _string += argument[_i];
        ++_i;
    }
    
    show_debug_message(_string);
    
    return _string;
}