shader_type canvas_item;

uniform float size: hint_range(0.0, 2);

void vertex() {
}

void fragment() {
	float pixel = UV.x + UV.y;
	float mask = step(pixel, size);

	COLOR.a *= 1.0 - mask;
}
