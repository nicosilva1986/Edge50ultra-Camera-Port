// SPDX-License-Identifier: MIT
package com.motorola.camera.custom;

import android.opengl.EGL14;
import android.opengl.GLES20;
import android.opengl.GLES31;
import java.nio.ByteBuffer;

/**
 * Offscreen 2-pass linear {@code RGBA16F} OpenGL ES 3.x portrait aperture renderer on Adreno 735.
 *
 * <p>Pass 1 renders a linear-light background layer premultiplied by {@code (1 - M)} into a
 * floating-point {@code RGBA16F} FBO (with automatic {@code RGBA8} fallback if unsupported).
 * Pass 2 gathers 32 aperture taps with HDR specular expansion, normalizes {@code RGB / max(A, 1e-4)}
 * to eliminate hair/edge bleed halos, composites linearly with the sharp foreground subject, and
 * encodes to sRGB. All VRAM objects are released before returning.
 */
final class OffscreenBokeh {
    static final String VERTEX = "#version 300 es\n"
            + "precision highp float;\n"
            + "precision highp int;\n"
            + "out vec2 uv;\n"
            + "void main(){ uv=vec2(float((gl_VertexID<<1)&2),float(gl_VertexID&2));"
            + "gl_Position=vec4(uv*2.0-1.0,0.0,1.0); }";

    static final String PREMULT_FRAGMENT = String.join("\n",
            "#version 300 es",
            "precision highp float;",
            "precision highp int;",
            "in vec2 uv;",
            "out vec4 outputColor;",
            "uniform sampler2D image, depth;",
            "uniform float focus;",
            "vec3 toLin(vec3 s){ bvec3 lo=lessThanEqual(s,vec3(0.04045)); return mix(pow((s+0.055)/1.055,vec3(2.4)),s/12.92,lo); }",
            "float coc(float d){return smoothstep(3.0/255.0,71.0/255.0,abs(d-focus));}",
            "void main(){",
            " float d=texture(depth,uv).r;",
            " float c=coc(d);",
            " float fgM=1.0-smoothstep(0.02,0.28,c);",
            " float bgA=1.0-fgM;",
            " vec3 lin=toLin(texture(image,uv).rgb);",
            " outputColor=vec4(lin*bgA,bgA);",
            "}");

    static final String GATHER_FRAGMENT = String.join("\n",
            "#version 300 es",
            "precision highp float;",
            "precision highp int;",
            "in vec2 uv;",
            "out vec4 outputColor;",
            "uniform sampler2D image, depth, premultBg;",
            "uniform vec2 radius;",
            "uniform float focus;",
            "uniform int style;",
            "uniform vec3 taps[32];",
            "vec3 toLin(vec3 s){ bvec3 lo=lessThanEqual(s,vec3(0.04045)); return mix(pow((s+0.055)/1.055,vec3(2.4)),s/12.92,lo); }",
            "vec3 toSrgb(vec3 l){ l=clamp(l,0.0,1.0); bvec3 lo=lessThanEqual(l,vec3(0.0031308)); return mix(1.055*pow(l,vec3(1.0/2.4))-0.055,12.92*l,lo); }",
            "float coc(float d){return smoothstep(3.0/255.0,71.0/255.0,abs(d-focus));}",
            "float dweight(float d,float ds,float c){return (1.0-smoothstep(18.0/255.0,46.0/255.0,abs(d-ds)))*step(c*0.38,coc(ds));}",
            "void main(){",
            " float d=texture(depth,uv).r; float c=coc(d);",
            " float fgM=1.0-smoothstep(0.02,0.28,c);",
            " vec3 origSrgb=texture(image,uv).rgb;",
            " if(c<0.02 || fgM>=0.995){outputColor=vec4(origSrgb,1.0);return;}",
            " vec3 origLin=toLin(origSrgb);",
            " vec2 radial=uv-0.5; float edge=length(radial); vec2 n=radial/max(edge,0.0001);",
            " float a=1.7*edge*c; mat2 rot=mat2(cos(a),sin(a),-sin(a),cos(a));",
            " vec3 accRgb=vec3(0.0); float accA=0.0;",
            " for(int i=0;i<32;++i){",
            "   vec2 p=taps[i].xy;",
            "   if(style==1){p=rot*p; p-=n*dot(n,p)*edge*0.8;}",
            "   else if(style!=4){p-=n*dot(n,p)*edge*edge*0.22;}",
            "   vec2 at=clamp(uv+p*radius*c,vec2(0.0),vec2(1.0)); float ds=texture(depth,at).r;",
            "   float dw=dweight(d,ds,c);",
            "   if(dw<=0.0) continue;",
            "   vec4 pm=texture(premultBg,at);",
            "   if(pm.a<=0.0001) continue;",
            "   vec3 lin=pm.rgb/pm.a;",
            "   float luma=dot(lin,vec3(0.2126,0.7152,0.0722));",
            "   float spec=1.0+1.35*smoothstep(0.72,1.0,luma)*c;",
            "   float w=taps[i].z*dw;",
            "   accRgb+=pm.rgb*spec*w; accA+=pm.a*w;",
            " }",
            " vec3 bgLin=accA>0.0001?accRgb/accA:origLin;",
            " if(style==4){",
            "   vec2 streak=vec2(radius.x*c,0.0);",
            "   vec3 sRgb=vec3(0.0); float sA=0.0;",
            "   for(int k=-1;k<=1;k+=2){",
            "     vec2 sat=clamp(uv+float(k)*streak,vec2(0.0),vec2(1.0));",
            "     float sds=texture(depth,sat).r;",
            "     float dw=dweight(d,sds,c);",
            "     if(dw>0.0){",
            "       vec4 spm=texture(premultBg,sat);",
            "       if(spm.a>0.0001){ sRgb+=spm.rgb*dw; sA+=spm.a*dw; }",
            "     }",
            "   }",
            "   if(sA>0.0001){",
            "     vec3 b=sRgb/sA;",
            "     bgLin+=0.18*c*vec3(0.45,0.85,1.0)*max(0.0,max(b.r,max(b.g,b.b))-0.68);",
            "   }",
            " }",
            " vec3 outLin=mix(bgLin,origLin,fgM);",
            " outputColor=vec4(toSrgb(outLin),1.0);",
            "}");

    private OffscreenBokeh() {}

    static int[] render(int[] image, byte[] depth, int width, int height, int focus, int style) {
        return render(image, depth, width, height, focus, style, 1.0f);
    }

    static int[] render(int[] image, byte[] depth, int width, int height, int focus, int style, float radiusScale) {
        if (image == null || depth == null || width <= 0 || height <= 0
                || image.length < width * height || depth.length < width * height) {
            return null;
        }
        // Leave any caller-owned preview GL context untouched; acquire our worker Pbuffer context otherwise.
        if (!EGL14.EGL_NO_CONTEXT.equals(EGL14.eglGetCurrentContext())) return null;
        try (GpuComputeContext.Scope scope = GpuComputeContext.acquire()) {
            if (scope == null || !scope.active) return null;
            return drawTwoPassFbo(image, depth, width, height, focus, style, radiusScale);
        } catch (RuntimeException | LinkageError failure) {
            return null;
        }
    }

    private static int[] drawTwoPassFbo(int[] pixels, byte[] depth, int width, int height,
                                        int focus, int style, float radiusScale) {
        int vertex = 0, premultFrag = 0, gatherFrag = 0, premultProg = 0, gatherProg = 0;
        int[] texIds = new int[4]; // 0=image, 1=depth, 2=premultBg (RGBA16F), 3=out (RGBA8)
        int[] fboIds = new int[2]; // 0=premult FBO, 1=out FBO
        try {
            vertex = compile(GLES20.GL_VERTEX_SHADER, VERTEX);
            premultFrag = compile(GLES20.GL_FRAGMENT_SHADER, PREMULT_FRAGMENT);
            gatherFrag = compile(GLES20.GL_FRAGMENT_SHADER, GATHER_FRAGMENT);
            if (vertex == 0 || premultFrag == 0 || gatherFrag == 0) return null;

            premultProg = link(vertex, premultFrag);
            gatherProg = link(vertex, gatherFrag);
            if (premultProg == 0 || gatherProg == 0) return null;

            GLES20.glGenTextures(4, texIds, 0);
            GLES20.glGenFramebuffers(2, fboIds, 0);
            if (texIds[0] == 0 || texIds[1] == 0 || texIds[2] == 0 || texIds[3] == 0
                    || fboIds[0] == 0 || fboIds[1] == 0) {
                return null;
            }

            // Pass 1 render target: linear premultiplied RGBA16F (falls back to RGBA8 if float FBO unsupported).
            GLES20.glBindTexture(GLES20.GL_TEXTURE_2D, texIds[2]);
            GLES20.glTexParameteri(GLES20.GL_TEXTURE_2D, GLES20.GL_TEXTURE_MIN_FILTER, GLES20.GL_LINEAR);
            GLES20.glTexParameteri(GLES20.GL_TEXTURE_2D, GLES20.GL_TEXTURE_MAG_FILTER, GLES20.GL_LINEAR);
            GLES20.glTexParameteri(GLES20.GL_TEXTURE_2D, GLES20.GL_TEXTURE_WRAP_S, GLES20.GL_CLAMP_TO_EDGE);
            GLES20.glTexParameteri(GLES20.GL_TEXTURE_2D, GLES20.GL_TEXTURE_WRAP_T, GLES20.GL_CLAMP_TO_EDGE);
            GLES20.glTexImage2D(GLES20.GL_TEXTURE_2D, 0, GLES31.GL_RGBA16F, width, height, 0,
                    GLES20.GL_RGBA, GLES31.GL_HALF_FLOAT, null);
            GLES20.glBindFramebuffer(GLES20.GL_FRAMEBUFFER, fboIds[0]);
            GLES20.glFramebufferTexture2D(GLES20.GL_FRAMEBUFFER, GLES20.GL_COLOR_ATTACHMENT0,
                    GLES20.GL_TEXTURE_2D, texIds[2], 0);
            if (GLES20.glCheckFramebufferStatus(GLES20.GL_FRAMEBUFFER) != GLES20.GL_FRAMEBUFFER_COMPLETE) {
                GLES20.glGetError();
                GLES20.glTexImage2D(GLES20.GL_TEXTURE_2D, 0, GLES20.GL_RGBA, width, height, 0,
                        GLES20.GL_RGBA, GLES20.GL_UNSIGNED_BYTE, null);
                if (GLES20.glCheckFramebufferStatus(GLES20.GL_FRAMEBUFFER) != GLES20.GL_FRAMEBUFFER_COMPLETE) {
                    return null;
                }
            }

            // Pass 2 render target: final sRGB RGBA8 for glReadPixels.
            GLES20.glBindTexture(GLES20.GL_TEXTURE_2D, texIds[3]);
            GLES20.glTexParameteri(GLES20.GL_TEXTURE_2D, GLES20.GL_TEXTURE_MIN_FILTER, GLES20.GL_NEAREST);
            GLES20.glTexParameteri(GLES20.GL_TEXTURE_2D, GLES20.GL_TEXTURE_MAG_FILTER, GLES20.GL_NEAREST);
            GLES20.glTexParameteri(GLES20.GL_TEXTURE_2D, GLES20.GL_TEXTURE_WRAP_S, GLES20.GL_CLAMP_TO_EDGE);
            GLES20.glTexParameteri(GLES20.GL_TEXTURE_2D, GLES20.GL_TEXTURE_WRAP_T, GLES20.GL_CLAMP_TO_EDGE);
            GLES20.glTexImage2D(GLES20.GL_TEXTURE_2D, 0, GLES20.GL_RGBA, width, height, 0,
                    GLES20.GL_RGBA, GLES20.GL_UNSIGNED_BYTE, null);
            GLES20.glBindFramebuffer(GLES20.GL_FRAMEBUFFER, fboIds[1]);
            GLES20.glFramebufferTexture2D(GLES20.GL_FRAMEBUFFER, GLES20.GL_COLOR_ATTACHMENT0,
                    GLES20.GL_TEXTURE_2D, texIds[3], 0);
            if (GLES20.glCheckFramebufferStatus(GLES20.GL_FRAMEBUFFER) != GLES20.GL_FRAMEBUFFER_COMPLETE) {
                return null;
            }

            ByteBuffer imageBuf = ByteBuffer.allocateDirect(4 * pixels.length);
            ByteBuffer depthBuf = ByteBuffer.allocateDirect(4 * pixels.length);
            for (int i = 0; i < pixels.length; i++) {
                int color = pixels[i];
                imageBuf.put((byte) (color >>> 16)).put((byte) (color >>> 8)).put((byte) color).put((byte) 255);
                depthBuf.put(depth[i]).put((byte) 0).put((byte) 0).put((byte) 255);
            }
            imageBuf.flip();
            depthBuf.flip();

            // Upload input textures on units 0 and 1.
            GLES20.glUseProgram(premultProg);
            uploadTexture(premultProg, "image", texIds[0], imageBuf, width, height, 0, GLES20.GL_LINEAR);
            uploadTexture(premultProg, "depth", texIds[1], depthBuf, width, height, 1, GLES20.GL_NEAREST);
            float focusNorm = focus / 255f;
            GLES20.glUniform1f(GLES20.glGetUniformLocation(premultProg, "focus"), focusNorm);
            GLES20.glBindFramebuffer(GLES20.GL_FRAMEBUFFER, fboIds[0]);
            GLES20.glViewport(0, 0, width, height);
            GLES20.glDrawArrays(GLES20.GL_TRIANGLES, 0, 3);

            // Pass 2: gather premultiplied background + linear composite.
            GLES20.glBindFramebuffer(GLES20.GL_FRAMEBUFFER, fboIds[1]);
            GLES20.glUseProgram(gatherProg);
            GLES20.glActiveTexture(GLES20.GL_TEXTURE0);
            GLES20.glBindTexture(GLES20.GL_TEXTURE_2D, texIds[0]);
            GLES20.glUniform1i(GLES20.glGetUniformLocation(gatherProg, "image"), 0);
            GLES20.glActiveTexture(GLES20.GL_TEXTURE0 + 1);
            GLES20.glBindTexture(GLES20.GL_TEXTURE_2D, texIds[1]);
            GLES20.glUniform1i(GLES20.glGetUniformLocation(gatherProg, "depth"), 1);
            GLES20.glActiveTexture(GLES20.GL_TEXTURE0 + 2);
            GLES20.glBindTexture(GLES20.GL_TEXTURE_2D, texIds[2]);
            GLES20.glUniform1i(GLES20.glGetUniformLocation(gatherProg, "premultBg"), 2);
            GLES20.glUniform1i(GLES20.glGetUniformLocation(gatherProg, "style"), style);
            GLES20.glUniform1f(GLES20.glGetUniformLocation(gatherProg, "focus"), focusNorm);
            float safeScale = Math.max(0.70f, Math.min(1.45f, Float.isFinite(radiusScale) ? radiusScale : 1.0f));
            float radius = Math.max(2f, Math.min(width, height) * 0.027f * safeScale);
            GLES20.glUniform2f(GLES20.glGetUniformLocation(gatherProg, "radius"), radius / width, radius / height);
            GLES20.glUniform3fv(GLES20.glGetUniformLocation(gatherProg, "taps[0]"), BokehKernel.TAPS,
                    BokehKernel.aperture(style), 0);
            GLES20.glViewport(0, 0, width, height);
            GLES20.glDrawArrays(GLES20.GL_TRIANGLES, 0, 3);

            imageBuf.clear();
            GLES20.glReadPixels(0, 0, width, height, GLES20.GL_RGBA, GLES20.GL_UNSIGNED_BYTE, imageBuf);
            if (GLES20.glGetError() != 0) return null;
            imageBuf.rewind();
            int[] result = new int[pixels.length];
            for (int i = 0; i < result.length; i++) {
                result[i] = 0xff000000 | ((imageBuf.get() & 255) << 16)
                        | ((imageBuf.get() & 255) << 8) | (imageBuf.get() & 255);
                imageBuf.get();
            }
            return result;
        } finally {
            try {
                GLES20.glBindFramebuffer(GLES20.GL_FRAMEBUFFER, 0);
                GLES20.glUseProgram(0);
                if (fboIds[0] != 0 || fboIds[1] != 0) GLES20.glDeleteFramebuffers(2, fboIds, 0);
                if (texIds[0] != 0 || texIds[1] != 0 || texIds[2] != 0 || texIds[3] != 0) {
                    GLES20.glDeleteTextures(4, texIds, 0);
                }
                if (premultProg != 0) GLES20.glDeleteProgram(premultProg);
                if (gatherProg != 0) GLES20.glDeleteProgram(gatherProg);
                if (vertex != 0) GLES20.glDeleteShader(vertex);
                if (premultFrag != 0) GLES20.glDeleteShader(premultFrag);
                if (gatherFrag != 0) GLES20.glDeleteShader(gatherFrag);
            } catch (RuntimeException | LinkageError ignored) {}
        }
    }

    private static int link(int vertex, int fragment) {
        int program = GLES20.glCreateProgram();
        if (program == 0) return 0;
        GLES20.glAttachShader(program, vertex);
        GLES20.glAttachShader(program, fragment);
        GLES20.glLinkProgram(program);
        int[] status = new int[1];
        GLES20.glGetProgramiv(program, GLES20.GL_LINK_STATUS, status, 0);
        if (status[0] == 0) {
            GLES20.glDeleteProgram(program);
            return 0;
        }
        return program;
    }

    private static int compile(int type, String source) {
        int shader = GLES20.glCreateShader(type);
        if (shader == 0) return 0;
        GLES20.glShaderSource(shader, source);
        GLES20.glCompileShader(shader);
        int[] status = new int[1];
        GLES20.glGetShaderiv(shader, GLES20.GL_COMPILE_STATUS, status, 0);
        if (status[0] == 0) {
            GLES20.glDeleteShader(shader);
            return 0;
        }
        return shader;
    }

    private static void uploadTexture(int program, String name, int texId, ByteBuffer data,
                                      int width, int height, int unit, int filter) {
        GLES20.glActiveTexture(GLES20.GL_TEXTURE0 + unit);
        GLES20.glBindTexture(GLES20.GL_TEXTURE_2D, texId);
        GLES20.glTexParameteri(GLES20.GL_TEXTURE_2D, GLES20.GL_TEXTURE_MIN_FILTER, filter);
        GLES20.glTexParameteri(GLES20.GL_TEXTURE_2D, GLES20.GL_TEXTURE_MAG_FILTER, filter);
        GLES20.glTexParameteri(GLES20.GL_TEXTURE_2D, GLES20.GL_TEXTURE_WRAP_S, GLES20.GL_CLAMP_TO_EDGE);
        GLES20.glTexParameteri(GLES20.GL_TEXTURE_2D, GLES20.GL_TEXTURE_WRAP_T, GLES20.GL_CLAMP_TO_EDGE);
        GLES20.glTexImage2D(GLES20.GL_TEXTURE_2D, 0, GLES20.GL_RGBA, width, height, 0,
                GLES20.GL_RGBA, GLES20.GL_UNSIGNED_BYTE, data);
        GLES20.glUniform1i(GLES20.glGetUniformLocation(program, name), unit);
    }
}
