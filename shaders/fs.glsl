#version 330 core

in vec3 fragPosition;

uniform vec3 u_lightSource;

out vec4 finalColor;

void main() {
	vec3 unitPosition = normalize(fragPosition);
	vec3 color = vec3(unitPosition * 0.5 + 0.5);
	float pct = dot(normalize(u_lightSource), unitPosition);
	finalColor = vec4(mix(vec3(0.0), color, pct), 1.0);
}
