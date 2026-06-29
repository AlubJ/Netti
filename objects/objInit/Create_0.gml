/// @description 

var _id = MultiClientGetID();

switch(_id) {
    case 0: window_set_position(
        window_get_x()-(window_get_width()/2) - 32,
        window_get_y()
    );
    break;
    
    case 1: 
    window_set_position(
        window_get_x()+(window_get_width()/2) + 32,
        window_get_y()
    );
    break;
}

switch(_id) {
    case 0:
        instance_create_layer(0,0,layer,objServer);
		window_set_caption("Server");
        instance_destroy();
    break;
    
    default:
        instance_create_layer(0,0,layer,objClient);
		window_set_caption("Client");
        instance_destroy();
    break;
}

instance_create_depth(60, 60, 0, objPlayer);

show_debug_overlay(true);