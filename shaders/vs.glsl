#version 330 core

//in vec2 vertexTexCoord;
//in vec3 vertexNormal;
//in vec3 vertexColor;

//out vec2 fragTexCoord;
//out vec3 fragNormal;
//out vec3 fragColor;

in vec3 vertexPosition;

uniform mat4 mvp;

out vec3 fragPosition;

void main() {
//    fragTexCoord = vertexTexCoord;
//    fragNormal = vertexNormal;
//    fragColor = vertexColor;

    fragPosition = vertexPosition;
    gl_Position = mvp * vec4(vertexPosition, 1.0);
}
