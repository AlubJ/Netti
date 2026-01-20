// Feather disable all
///
/// Read data from Netti Interchange Format, returns back nested structs and arrays.
///
///	Based on the custom binary implementation by @JujuAdams.
///
/// @param {Id.Buffer} buffer The NIF data to be decoded.
/// @param {Real} offset The offset to start the read at.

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
    0x0B  -  instance ID
*/

function NIFReadBuffer(_buffer, _offset = 0)
{
    var _oldOffset = buffer_tell(_buffer);
	
    buffer_seek(_buffer, buffer_seek_start, _offset);
    var _value = __NIFFromBufferValue(_buffer);
	
    buffer_seek(_buffer, buffer_seek_start, _oldOffset);
    return _value;
}

/// @ignore
function __NIFFromBufferValue(_buffer)
{
    var _datatype = buffer_read(_buffer, buffer_u8);
    switch(_datatype)
    {
        case 0x01: // struct
			var _nextByte = buffer_peek(_buffer, buffer_tell(_buffer), buffer_u8);
            var _struct = {  };
            
            while (_nextByte != 0x00)
            {
                var _name = buffer_read(_buffer, buffer_string);
                _struct[$ _name] = __NIFFromBufferValue(_buffer);
				var _nextByte = buffer_peek(_buffer, buffer_tell(_buffer), buffer_u8);
            }
			
			buffer_read(_buffer, buffer_u8);
            
            return _struct;
        break;
        
        case 0x02: // array
			var _nextByte = buffer_peek(_buffer, buffer_tell(_buffer), buffer_u8);;
            var _array = [  ];
            
            while (_nextByte != 0x00)
            {
                array_push(_array, __NIFFromBufferValue(_buffer));
				var _nextByte = buffer_peek(_buffer, buffer_tell(_buffer), buffer_u8);
            }
			
			buffer_read(_buffer, buffer_u8);
            
            return _array;
        break;
        
        case 0x03: // string
            return buffer_read(_buffer, buffer_string);
        break;
        
        case 0x04: // f64
            return buffer_read(_buffer, buffer_f64);
        break;
        
        case 0x05: // false
            return false;
        break;
        
        case 0x06: // true
            return true;
        break;
        
        case 0x07: // undefined
            return undefined;
        break;
        
        case 0x08: // s32
            return buffer_read(_buffer, buffer_s32);
        break;
        
        case 0x09: // u64
            return int64(buffer_read(_buffer, buffer_u64));
        break;
        
        case 0x0A: // pointer
            return ptr(buffer_read(_buffer, buffer_u64));
        break;
        
        case 0x0B: // instance ID reference
            return real(buffer_read(_buffer, buffer_u64)); //We can't make an instance ID reference so return a real number instead
        break;
        
        default:
            __NettiError("NIF: Unsupported datatype " + string(buffer_peek(_buffer, buffer_u8, buffer_tell(_buffer)-1)) + " (position = " + string(buffer_tell(_buffer) - 1) + ")");
        break;
    }
}