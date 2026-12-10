
#define WorldData_Read
#include "shaders/vox.glsl"


layout (local_size_x = 16, local_size_y = 16, local_size_z = 1) in;

layout (binding=0,rgba16f) uniform writeonly image2D u_output;


#ifdef Compute
void main() {
    ivec2 pixel_coord = ivec2(gl_GlobalInvocationID.xy);
    ivec2 output_size = imageSize(u_output);
    if (any(greaterThanEqual(pixel_coord, output_size))) return;

    vec4 output_value = vec4(1.0, 0.0, 0.0, 1.0);
    imageStore(u_output, pixel_coord, output_value);
}
#endif