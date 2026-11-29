shader_type spatial;
render_mode blend_mul, unshaded;


uniform float multiply = 1.0;
uniform float add = 0.0;
uniform vec2 UV_mid = vec2(0.5);
uniform float ring_amounts = 1.0;
uniform float time_speed = 1.0;
uniform float effect = 1.0;
uniform float turn_off = 1.0;
void vertex() {
	// Called for every vertex the material is visible on.
}

void fragment() {
	float UV_dist  = distance(UV,UV_mid)*ring_amounts+TIME*time_speed;
	//float time_sin = sin(TIME*time_speed);
	float value = (sin(UV_dist*PI*PI)+1.0)*0.5;
	
	//ALBEDO = vec3(value);
	//vec4 c_t = texture(cool_texture,UV);
	//vec4 modified_c_t = c_t*(value*multiply+add);
	float value_modified = (value*multiply+add);
	value_modified = mix(1.0,value_modified,effect*turn_off);
	ALBEDO = vec3(1.0)*value_modified;
}

//void light() {
//	// Called for every pixel for every light affecting the material.
//	// Uncomment to replace the default light processing function with this one.
//}
