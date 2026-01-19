// Feather disable all
///
/// Write data to Netti Interchange Format, returns back the buffer.
///
///	Based on the custom binary implementation by @JujuAdams.
/// 
/// @param {Id.Buffer} buffer Buffer to write data to
/// @param {Any} struct/array The data to be encoded. Can contain structs, arrays, strings, and numbers.   N.B. Will not encode ds_list, ds_map etc.
/// @param [alphabetizeStructs=false]  Whether to alphabetize struct variable names. Incurs a performance penalty is set to <true>

/*
    0x00  -  terminator
    0x01  -  struct
    0x02  -  array
    0x03  -  string
    0x04  -  f64
    0x05  -  <false>
    0x06  -  <true>
    0x07  -  <undefined>
    0x08  -  s32
    0x09  -  u64
    0x0A  -  pointer
    0x0B  -  instance ID reference
*/

function NIFWriteBuffer(_buffer, _value)
{
    with(method_get_self(__NIFWriteStructIteratorMethod()))
    {
        __buffer = _buffer;
    }
    
    return __NIFWriteBuffer(_buffer, _value);
}

//We have to use this weird workaround because you can't static_get() a function you haven't run before
/// @ignore
function __NIFWriteStructIteratorMethod()
{
    static _method = method(
        {
            __buffer: undefined,
        },
        function(_name, _value)
        {
            if (!is_string(_name)) __NettiError("NIF keys must be strings");
            
            buffer_write(__buffer, buffer_string, _name);
            __NIFWriteBuffer(__buffer, _value);
        }
    );
    
    return _method;
}

/// @ignore
function __NIFWriteBuffer(_buffer, _value)
{
    static _structIteratorMethod = __NIFWriteStructIteratorMethod();
    
    if (is_method(_value)) //Implicitly also a struct so we have to check this first
    {
        buffer_write(_buffer, buffer_u8, 0x03); //Convert all methods to strings
        buffer_write(_buffer, buffer_string, string(_value));
    }
    else if (is_struct(_value))
    {
        var _struct = _value;
        var _count = variable_struct_names_count(_struct);
        
        buffer_write(_buffer, buffer_u8, 0x01); //Struct
        
        if (_count > 0)
        {
			struct_foreach(_struct, _structIteratorMethod);
        }
		
		buffer_write(_buffer, buffer_u8, 0x00);
    }
    else if (is_array(_value))
    {
        var _array = _value;
        var _count = array_length(_array);
        
        buffer_write(_buffer, buffer_u8, 0x02); ///Array
        
        var _i = 0;
        repeat(_count)
        {
            __NIFWriteBuffer(_buffer, _array[_i]);
            ++_i;
        }
		
		buffer_write(_buffer, buffer_u8, 0x00);
    }
    else if (is_string(_value))
    {
        buffer_write(_buffer, buffer_u8, 0x03); //String
        buffer_write(_buffer, buffer_string, _value);
    }
    else if (is_real(_value))
    {
        buffer_write(_buffer, buffer_u8, 0x04); //f64
        buffer_write(_buffer, buffer_f64, _value);
    }
    else if (is_bool(_value))
    {
        buffer_write(_buffer, buffer_u8, _value? 0x06 : 0x05); //<true> or <false>
    }
    else if (is_undefined(_value))
    {
        buffer_write(_buffer, buffer_u8, 0x07); //<undefined>
    }
    else if (is_int32(_value))
    {
        buffer_write(_buffer, buffer_u8, 0x08); //s32
        buffer_write(_buffer, buffer_s32, _value);
    }
    else if (is_int64(_value))
    {
        buffer_write(_buffer, buffer_u8, 0x09); //u64
        buffer_write(_buffer, buffer_u64, _value);
    }
    else if (is_ptr(_value))
    {
        buffer_write(_buffer, buffer_u8, 0x0A); //pointer
        buffer_write(_buffer, buffer_u64, int64(_value));
    }
    else if (typeof(_value) == "ref") // is_ref() doesn't exist as of 2022-10-23
    {
        buffer_write(_buffer, buffer_u8, 0x0B); //instance ID reference
        buffer_write(_buffer, buffer_u64, int64(real(_value))); //Serialize the numeric part of the reference
    }
    else
    {
        __NettiTrace("NIF Datatype \"" + typeof(_value) + "\" not supported");
    }
    
    return _buffer;
}