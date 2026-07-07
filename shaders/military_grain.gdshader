shader_type canvas_item;

uniform sampler2D screen_texture : hint_screen_texture, filter_linear_mipmap;
uniform float grain_intensity : hint_range(0.0, 0.2) = 0.035;
uniform float vignette_strength : hint_range(0.0, 2.0) = 0.55;
uniform vec3 color_tint = vec3(0.97, 0.94, 0.85);

void fragment() {
	vec4 color = texture(screen_texture, SCREEN_UV);

	float grain = fract(sin(dot(SCREEN_UV, vec2(12.9898, 78.233))) * 43758.5453);
	color.rgb += (grain - 0.5) * grain_intensity;

	vec2 uv = SCREEN_UV * (1.0 - SCREEN_UV.yx);
	float vignette = uv.x * uv.y * 15.0;
	vignette = pow(clamp(vignette, 0.0, 1.0), vignette_strength);
	color.rgb *= mix(0.5, 1.0, vignette);

	color.rgb *= color_tint;

	COLOR = color;
}
