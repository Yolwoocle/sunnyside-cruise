shader_type canvas_item;

uniform vec4 outline_color : source_color = vec4(0.0, 0.0, 0.0, 1.0);
varying vec4 text_color;
uniform float alpha = 1.0;

void vertex() {
	text_color = COLOR;
}

void fragment() {
	vec2 px = TEXTURE_PIXEL_SIZE;
	float a = texture(TEXTURE, UV).a;
	
	float n = texture(TEXTURE, UV + vec2(px.x, 0.0)).a;
	n = max(n, texture(TEXTURE, UV - vec2(px.x, 0.0)).a);
	n = max(n, texture(TEXTURE, UV + vec2(0.0, px.y)).a);
	n = max(n, texture(TEXTURE, UV - vec2(0.0, px.y)).a);
	
	COLOR.rgb = mix(outline_color.rgb, text_color.rgb, a);
	COLOR.a = max(a, n * outline_color.a) * text_color.a * alpha;
}
