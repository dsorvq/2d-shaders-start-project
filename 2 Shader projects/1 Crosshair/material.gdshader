shader_type canvas_item;

uniform float center_size: hint_range(0.0, 1.0) = 0.5;
uniform float inner_circle_size: hint_range(0.0, 1.0) = 0.5;
uniform float outer_circle_size: hint_range(0.0, 1.0) = 0.7;

uniform float rectangle_size: hint_range(0.0, 1.0) = 0.3;

float circle(vec2 position, float size) {
    return step(distance(vec2(0.5, 0.5), position), size);
}

float one_if_x_gt(float x, float edge) {
    return step(edge, x);
}

float one_if_x_lt(float x, float edge) {
    return step(x, edge);
}

void fragment() {
    COLOR.rgb = vec3(1.0);

    float center = circle(UV, center_size / 10.0);

    float outer_circle = circle(UV, outer_circle_size);
    float inner_circle = circle(UV, inner_circle_size);

    float rectangle_vertical = one_if_x_lt(distance(0.5, UV.y), rectangle_size);
    float rectangle_horizontal = one_if_x_lt(distance(0.5, UV.x), rectangle_size);
    float crest = min(1, rectangle_horizontal + rectangle_vertical);

    float final = center + max(0, (outer_circle - inner_circle - crest));

    COLOR.a = final;
}

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
