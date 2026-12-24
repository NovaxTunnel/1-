shader_type spatial;
uniform vec3 base_color : source_color;
uniform float metallic : hint_range(0.0, 1.0) = 0.9;
uniform float roughness : hint_range(0.0, 1.0) = 0.1;
uniform vec3 emission_color : source_color = vec3(0.0, 1.0, 1.0);
uniform float emission_strength : hint_range(0.0, 10.0) = 5.0;

void fragment() {
    float noise = sin(VERTEX.x * 100.0) * cos(VERTEX.z * 100.0) * 0.01;
    ALBEDO = base_color + noise;
    METALLIC = metallic;
    ROUGHNESS = roughness;
    EMISSION = emission_color * emission_strength;
}
