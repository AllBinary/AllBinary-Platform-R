#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
# 
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
# 
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
# 
# Created By: Travis Berthelot
#   
# Generated Code Do Not Modify
# package org.allbinary.opengles

#JOGLEToKhronosGL10
JOGL10.jclass <- JR.newClass("JOGL10", function() JObject.jclass, function() list(GL10.jclass),
    list(RED = NULL, GREEN = NULL, BLUE = NULL, ALPHA = NULL, PNAME = NULL, j_PNAME = NULL, PARAM = NULL, PARAMS = NULL, LIGHT = NULL, FACE = NULL, TARGET = NULL, gl10 = NULL, glu = NULL, GL_LINE = 0, GL_QUAD_STRIP = 0), FALSE)
JOGL10.jclinitDone <- FALSE
JOGL10.jclinit <- function() {
    if (!JOGL10.jclinitDone) {
        JOGL10.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

JOGL10.jfields <- function(this) {
    this$RED <- "red: "
    this$GREEN <- " green: "
    this$BLUE <- " blue: "
    this$ALPHA <- " alpha: "
    this$PNAME <- "pname: "
    this$j_PNAME <- " pname: "
    this$PARAM <- " param: "
    this$PARAMS <- " params: "
    this$LIGHT <- "light: "
    this$FACE <- "face: "
    this$TARGET <- "target: "
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

JOGL10.jinit_2 <- function(this, gl, gl2) {
    JObject.jinit_0(this)
    JOGL10.jfields(this)
        this$gl10 <- gl2
        this$glu <- GLU.jm_createGLU_1(this$gl10)
        this$GL_LINE <- GL2.jstatic_GL_LINE()
        this$GL_QUAD_STRIP <- GL2.jstatic_GL_QUAD_STRIP()
    invisible(this)
}
JOGL10.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(JOGL10.jclass); JOGL10.jinit_2(this, jp1, jp2); this }

JOGL10.jvm_getJOGLGL_0 <- function(this) {
        return(this$gl10)
}
JR.defineMethod(JOGL10.jclass, "jm_getJOGLGL_0", JOGL10.jvm_getJOGLGL_0)

JOGL10.jvm_glActiveTexture_1 <- function(this, texture) {
        JR.send(this$gl10, "jm_glActiveTexture_1", texture)
}
JR.defineMethod(JOGL10.jclass, "jm_glActiveTexture_1", JOGL10.jvm_glActiveTexture_1)

JOGL10.jvm_glAlphaFunc_2 <- function(this, func, ref) {
        JR.send(this$gl10, "jm_glAlphaFunc_2", func, ref)
}
JR.defineMethod(JOGL10.jclass, "jm_glAlphaFunc_2", JOGL10.jvm_glAlphaFunc_2)

JOGL10.jvm_glBindTexture_2 <- function(this, target, texture) {
        JR.send(this$gl10, "jm_glBindTexture_2", target, texture)
}
JR.defineMethod(JOGL10.jclass, "jm_glBindTexture_2", JOGL10.jvm_glBindTexture_2)

JOGL10.jvm_glBlendFunc_2 <- function(this, sfactor, dfactor) {
        JR.send(this$gl10, "jm_glBlendFunc_2", sfactor, dfactor)
}
JR.defineMethod(JOGL10.jclass, "jm_glBlendFunc_2", JOGL10.jvm_glBlendFunc_2)

JOGL10.jvm_glClear_1 <- function(this, mask) {
        JR.send(this$gl10, "jm_glClear_1", mask)
}
JR.defineMethod(JOGL10.jclass, "jm_glClear_1", JOGL10.jvm_glClear_1)

JOGL10.jvm_glClearColor_4 <- function(this, red, green, blue, alpha) {
        JR.send(this$gl10, "jm_glClearColor_4", red, green, blue, alpha)
}
JR.defineMethod(JOGL10.jclass, "jm_glClearColor_4", JOGL10.jvm_glClearColor_4)

JOGL10.jvm_glClearDepthf_1 <- function(this, depth) {
        JR.send(this$gl10, "jm_glClearDepthf_1", depth)
}
JR.defineMethod(JOGL10.jclass, "jm_glClearDepthf_1", JOGL10.jvm_glClearDepthf_1)

JOGL10.jvm_glClearStencil_1 <- function(this, s) {
        JR.send(this$gl10, "jm_glClearStencil_1", s)
}
JR.defineMethod(JOGL10.jclass, "jm_glClearStencil_1", JOGL10.jvm_glClearStencil_1)

JOGL10.jvm_glClientActiveTexture_1 <- function(this, texture) {
        JR.send(this$gl10, "jm_glClientActiveTexture_1", texture)
}
JR.defineMethod(JOGL10.jclass, "jm_glClientActiveTexture_1", JOGL10.jvm_glClientActiveTexture_1)

JOGL10.jvm_glColor4f_4 <- function(this, red, green, blue, alpha) {
        JR.send(this$gl10, "jm_glColor4f_4", red, green, blue, alpha)
}
JR.defineMethod(JOGL10.jclass, "jm_glColor4f_4", JOGL10.jvm_glColor4f_4)

JOGL10.jvm_glColorMask_4 <- function(this, red, green, blue, alpha) {
        JR.send(this$gl10, "jm_glColorMask_4", red, green, blue, alpha)
}
JR.defineMethod(JOGL10.jclass, "jm_glColorMask_4", JOGL10.jvm_glColorMask_4)

JOGL10.jvm_glColorPointer_4 <- function(this, size, type, stride, pointer) {
        JR.send(this$gl10, "jm_glColorPointer_4", size, type, stride, pointer)
}
JR.defineMethod(JOGL10.jclass, "jm_glColorPointer_4", JOGL10.jvm_glColorPointer_4)

JOGL10.jvm_glCompressedTexImage2D_8 <- function(this, target, level, internalformat, width, height, border, imageSize, data) {
        JR.send(this$gl10, "jm_glCompressedTexImage2D_8", target, level, internalformat, width, height, border, imageSize, data)
}
JR.defineMethod(JOGL10.jclass, "jm_glCompressedTexImage2D_8", JOGL10.jvm_glCompressedTexImage2D_8)

JOGL10.jvm_glCompressedTexSubImage2D_9 <- function(this, target, level, xoffset, yoffset, width, height, format, imageSize, data) {
        JR.send(this$gl10, "jm_glCompressedTexSubImage2D_9", target, level, xoffset, yoffset, width, height, format, imageSize, data)
}
JR.defineMethod(JOGL10.jclass, "jm_glCompressedTexSubImage2D_9", JOGL10.jvm_glCompressedTexSubImage2D_9)

JOGL10.jvm_glCopyTexImage2D_8 <- function(this, target, level, internalformat, x, y, width, height, border) {
        JR.send(this$gl10, "jm_glCopyTexImage2D_8", target, level, internalformat, x, y, width, height, border)
}
JR.defineMethod(JOGL10.jclass, "jm_glCopyTexImage2D_8", JOGL10.jvm_glCopyTexImage2D_8)

JOGL10.jvm_glCopyTexSubImage2D_8 <- function(this, target, level, xoffset, yoffset, x, y, width, height) {
        JR.send(this$gl10, "jm_glCopyTexSubImage2D_8", target, level, xoffset, yoffset, x, y, width, height)
}
JR.defineMethod(JOGL10.jclass, "jm_glCopyTexSubImage2D_8", JOGL10.jvm_glCopyTexSubImage2D_8)

JOGL10.jvm_glCullFace_1 <- function(this, mode) {
        JR.send(this$gl10, "jm_glCullFace_1", mode)
}
JR.defineMethod(JOGL10.jclass, "jm_glCullFace_1", JOGL10.jvm_glCullFace_1)

JOGL10.jvm_glDeleteTextures_3 <- function(this, n, textures, offset) {
        JR.send(this$gl10, "jm_glDeleteTextures_3", n, textures, offset)
}
JR.defineMethod(JOGL10.jclass, "jm_glDeleteTextures_3", JOGL10.jvm_glDeleteTextures_3)

JOGL10.jvm_glDeleteTextures_2 <- function(this, n, textures) {
        JR.send(this$gl10, "jm_glDeleteTextures_2", n, textures)
}
JR.defineMethod(JOGL10.jclass, "jm_glDeleteTextures_2", JOGL10.jvm_glDeleteTextures_2)

JOGL10.jvm_glDepthFunc_1 <- function(this, func) {
        JR.send(this$gl10, "jm_glDepthFunc_1", func)
}
JR.defineMethod(JOGL10.jclass, "jm_glDepthFunc_1", JOGL10.jvm_glDepthFunc_1)

JOGL10.jvm_glDepthMask_1 <- function(this, flag) {
        JR.send(this$gl10, "jm_glDepthMask_1", flag)
}
JR.defineMethod(JOGL10.jclass, "jm_glDepthMask_1", JOGL10.jvm_glDepthMask_1)

JOGL10.jvm_glDepthRangef_2 <- function(this, zNear, zFar) {
        JR.send(this$gl10, "jm_glDepthRangef_2", zNear, zFar)
}
JR.defineMethod(JOGL10.jclass, "jm_glDepthRangef_2", JOGL10.jvm_glDepthRangef_2)

JOGL10.jvm_glDisable_1 <- function(this, cap) {
        JR.send(this$gl10, "jm_glDisable_1", cap)
}
JR.defineMethod(JOGL10.jclass, "jm_glDisable_1", JOGL10.jvm_glDisable_1)

JOGL10.jvm_glDisableClientState_1 <- function(this, array) {
        JR.send(this$gl10, "jm_glDisableClientState_1", array)
}
JR.defineMethod(JOGL10.jclass, "jm_glDisableClientState_1", JOGL10.jvm_glDisableClientState_1)

JOGL10.jvm_glDrawArrays_3 <- function(this, mode, first, count) {
        JR.send(this$gl10, "jm_glDrawArrays_3", mode, first, count)
}
JR.defineMethod(JOGL10.jclass, "jm_glDrawArrays_3", JOGL10.jvm_glDrawArrays_3)

JOGL10.jvm_glDrawElements_4 <- function(this, mode, count, type, indices) {
        JR.send(this$gl10, "jm_glDrawElements_4", mode, count, type, indices)
}
JR.defineMethod(JOGL10.jclass, "jm_glDrawElements_4", JOGL10.jvm_glDrawElements_4)

JOGL10.jvm_glEnable_1 <- function(this, cap) {
        JR.send(this$gl10, "jm_glEnable_1", cap)
}
JR.defineMethod(JOGL10.jclass, "jm_glEnable_1", JOGL10.jvm_glEnable_1)

JOGL10.jvm_glEnableClientState_1 <- function(this, array) {
        JR.send(this$gl10, "jm_glEnableClientState_1", array)
}
JR.defineMethod(JOGL10.jclass, "jm_glEnableClientState_1", JOGL10.jvm_glEnableClientState_1)

JOGL10.jvm_glFinish_0 <- function(this) {
        JR.send(this$gl10, "jm_glFinish_0")
}
JR.defineMethod(JOGL10.jclass, "jm_glFinish_0", JOGL10.jvm_glFinish_0)

JOGL10.jvm_glFlush_0 <- function(this) {
        JR.send(this$gl10, "jm_glFlush_0")
}
JR.defineMethod(JOGL10.jclass, "jm_glFlush_0", JOGL10.jvm_glFlush_0)

JOGL10.jvm_glFogf_2 <- function(this, pname, param) {
        JR.send(this$gl10, "jm_glFogf_2", pname, param)
}
JR.defineMethod(JOGL10.jclass, "jm_glFogf_2", JOGL10.jvm_glFogf_2)

JOGL10.jvm_glFogfv_3 <- function(this, pname, params, offset) {
        JR.send(this$gl10, "jm_glFogfv_3", pname, params, offset)
}
JR.defineMethod(JOGL10.jclass, "jm_glFogfv_3", JOGL10.jvm_glFogfv_3)

JOGL10.jvm_glFogfv_2 <- function(this, pname, params) {
        JR.send(this$gl10, "jm_glFogfv_2", pname, params)
}
JR.defineMethod(JOGL10.jclass, "jm_glFogfv_2", JOGL10.jvm_glFogfv_2)

JOGL10.jvm_glFrontFace_1 <- function(this, mode) {
        JR.send(this$gl10, "jm_glFrontFace_1", mode)
}
JR.defineMethod(JOGL10.jclass, "jm_glFrontFace_1", JOGL10.jvm_glFrontFace_1)

JOGL10.jvm_glFrustumf_6 <- function(this, left, right, bottom, top, zNear, zFar) {
        JR.send(this$gl10, "jm_glFrustumf_6", left, right, bottom, top, zNear, zFar)
}
JR.defineMethod(JOGL10.jclass, "jm_glFrustumf_6", JOGL10.jvm_glFrustumf_6)

JOGL10.jvm_glGenTextures_3 <- function(this, n, textures, offset) {
        JR.send(this$gl10, "jm_glGenTextures_3", n, textures, offset)
}
JR.defineMethod(JOGL10.jclass, "jm_glGenTextures_3", JOGL10.jvm_glGenTextures_3)

JOGL10.jvm_glGenTextures_2 <- function(this, n, textures) {
        JR.send(this$gl10, "jm_glGenTextures_2", n, textures)
}
JR.defineMethod(JOGL10.jclass, "jm_glGenTextures_2", JOGL10.jvm_glGenTextures_2)

JOGL10.jvm_glGetError_0 <- function(this) {
        return(JR.send(this$gl10, "jm_glGetError_0"))
}
JR.defineMethod(JOGL10.jclass, "jm_glGetError_0", JOGL10.jvm_glGetError_0)

JOGL10.jvm_glGetIntegerv_3 <- function(this, pname, params, offset) {
        JR.send(this$gl10, "jm_glGetIntegerv_3", pname, params, offset)
}
JR.defineMethod(JOGL10.jclass, "jm_glGetIntegerv_3", JOGL10.jvm_glGetIntegerv_3)

JOGL10.jvm_glGetIntegerv_2 <- function(this, pname, params) {
        JR.send(this$gl10, "jm_glGetIntegerv_2", pname, params)
}
JR.defineMethod(JOGL10.jclass, "jm_glGetIntegerv_2", JOGL10.jvm_glGetIntegerv_2)

JOGL10.jvm_glGetString_1 <- function(this, name) {
        return(JR.send(this$gl10, "jm_glGetString_1", name))
}
JR.defineMethod(JOGL10.jclass, "jm_glGetString_1", JOGL10.jvm_glGetString_1)

JOGL10.jvm_glHint_2 <- function(this, target, mode) {
        JR.send(this$gl10, "jm_glHint_2", target, mode)
}
JR.defineMethod(JOGL10.jclass, "jm_glHint_2", JOGL10.jvm_glHint_2)

JOGL10.jvm_glLightModelf_2 <- function(this, pname, param) {
        JR.send(this$gl10, "jm_glLightModelf_2", pname, param)
}
JR.defineMethod(JOGL10.jclass, "jm_glLightModelf_2", JOGL10.jvm_glLightModelf_2)

JOGL10.jvm_glLightModelfv_3 <- function(this, pname, params, offset) {
        JR.send(this$gl10, "jm_glLightModelfv_3", pname, params, offset)
}
JR.defineMethod(JOGL10.jclass, "jm_glLightModelfv_3", JOGL10.jvm_glLightModelfv_3)

JOGL10.jvm_glLightModelfv_2 <- function(this, pname, params) {
        JR.send(this$gl10, "jm_glLightModelfv_2", pname, params)
}
JR.defineMethod(JOGL10.jclass, "jm_glLightModelfv_2", JOGL10.jvm_glLightModelfv_2)

JOGL10.jvm_glLightf_3 <- function(this, light, pname, param) {
        JR.send(this$gl10, "jm_glLightf_3", light, pname, param)
}
JR.defineMethod(JOGL10.jclass, "jm_glLightf_3", JOGL10.jvm_glLightf_3)

JOGL10.jvm_glLightfv_4 <- function(this, light, pname, params, offset) {
        JR.send(this$gl10, "jm_glLightfv_4", light, pname, params, offset)
}
JR.defineMethod(JOGL10.jclass, "jm_glLightfv_4", JOGL10.jvm_glLightfv_4)

JOGL10.jvm_glLightfv_3 <- function(this, light, pname, params) {
        JR.send(this$gl10, "jm_glLightfv_3", light, pname, params)
}
JR.defineMethod(JOGL10.jclass, "jm_glLightfv_3", JOGL10.jvm_glLightfv_3)

JOGL10.jvm_glLineWidth_1 <- function(this, width) {
        JR.send(this$gl10, "jm_glLineWidth_1", width)
}
JR.defineMethod(JOGL10.jclass, "jm_glLineWidth_1", JOGL10.jvm_glLineWidth_1)

JOGL10.jvm_glLoadIdentity_0 <- function(this) {
        JR.send(this$gl10, "jm_glLoadIdentity_0")
}
JR.defineMethod(JOGL10.jclass, "jm_glLoadIdentity_0", JOGL10.jvm_glLoadIdentity_0)

JOGL10.jvm_glLoadMatrixf_2 <- function(this, m, offset) {
        JR.send(this$gl10, "jm_glLoadMatrixf_2", m, offset)
}
JR.defineMethod(JOGL10.jclass, "jm_glLoadMatrixf_2", JOGL10.jvm_glLoadMatrixf_2)

JOGL10.jvm_glLoadMatrixf_1 <- function(this, m) {
        JR.send(this$gl10, "jm_glLoadMatrixf_1", m)
}
JR.defineMethod(JOGL10.jclass, "jm_glLoadMatrixf_1", JOGL10.jvm_glLoadMatrixf_1)

JOGL10.jvm_glLogicOp_1 <- function(this, opcode) {
        JR.send(this$gl10, "jm_glLogicOp_1", opcode)
}
JR.defineMethod(JOGL10.jclass, "jm_glLogicOp_1", JOGL10.jvm_glLogicOp_1)

JOGL10.jvm_glMaterialf_3 <- function(this, face, pname, param) {
        JR.send(this$gl10, "jm_glMaterialf_3", face, pname, param)
}
JR.defineMethod(JOGL10.jclass, "jm_glMaterialf_3", JOGL10.jvm_glMaterialf_3)

JOGL10.jvm_glMaterialfv_4 <- function(this, face, pname, params, offset) {
        JR.send(this$gl10, "jm_glMaterialfv_4", face, pname, params, offset)
}
JR.defineMethod(JOGL10.jclass, "jm_glMaterialfv_4", JOGL10.jvm_glMaterialfv_4)

JOGL10.jvm_glMaterialfv_3 <- function(this, face, pname, params) {
        JR.send(this$gl10, "jm_glMaterialfv_3", face, pname, params)
}
JR.defineMethod(JOGL10.jclass, "jm_glMaterialfv_3", JOGL10.jvm_glMaterialfv_3)

JOGL10.jvm_glMatrixMode_1 <- function(this, mode) {
        JR.send(this$gl10, "jm_glMatrixMode_1", mode)
}
JR.defineMethod(JOGL10.jclass, "jm_glMatrixMode_1", JOGL10.jvm_glMatrixMode_1)

JOGL10.jvm_glMultMatrixf_2 <- function(this, m, offset) {
        JR.send(this$gl10, "jm_glMultMatrixf_2", m, offset)
}
JR.defineMethod(JOGL10.jclass, "jm_glMultMatrixf_2", JOGL10.jvm_glMultMatrixf_2)

JOGL10.jvm_glMultMatrixf_1 <- function(this, m) {
        JR.send(this$gl10, "jm_glMultMatrixf_1", m)
}
JR.defineMethod(JOGL10.jclass, "jm_glMultMatrixf_1", JOGL10.jvm_glMultMatrixf_1)

JOGL10.jvm_glMultiTexCoord4f_5 <- function(this, target, s, t, r, q) {
        JR.send(this$gl10, "jm_glMultiTexCoord4f_5", target, s, t, r, q)
}
JR.defineMethod(JOGL10.jclass, "jm_glMultiTexCoord4f_5", JOGL10.jvm_glMultiTexCoord4f_5)

JOGL10.jvm_glNormal3f_3 <- function(this, nx, ny, nz) {
        JR.send(this$gl10, "jm_glNormal3f_3", nx, ny, nz)
}
JR.defineMethod(JOGL10.jclass, "jm_glNormal3f_3", JOGL10.jvm_glNormal3f_3)

JOGL10.jvm_glNormalPointer_3 <- function(this, type, stride, pointer) {
        JR.send(this$gl10, "jm_glNormalPointer_3", type, stride, pointer)
}
JR.defineMethod(JOGL10.jclass, "jm_glNormalPointer_3", JOGL10.jvm_glNormalPointer_3)

JOGL10.jvm_glOrthof_6 <- function(this, left, right, bottom, top, zNear, zFar) {
        JR.send(this$gl10, "jm_glOrthof_6", left, right, bottom, top, zNear, zFar)
}
JR.defineMethod(JOGL10.jclass, "jm_glOrthof_6", JOGL10.jvm_glOrthof_6)

JOGL10.jvm_glPixelStorei_2 <- function(this, pname, param) {
        JR.send(this$gl10, "jm_glPixelStorei_2", pname, param)
}
JR.defineMethod(JOGL10.jclass, "jm_glPixelStorei_2", JOGL10.jvm_glPixelStorei_2)

JOGL10.jvm_glPointSize_1 <- function(this, size) {
        JR.send(this$gl10, "jm_glPointSize_1", size)
}
JR.defineMethod(JOGL10.jclass, "jm_glPointSize_1", JOGL10.jvm_glPointSize_1)

JOGL10.jvm_glPolygonOffset_2 <- function(this, factor, units) {
        JR.send(this$gl10, "jm_glPolygonOffset_2", factor, units)
}
JR.defineMethod(JOGL10.jclass, "jm_glPolygonOffset_2", JOGL10.jvm_glPolygonOffset_2)

JOGL10.jvm_glPopMatrix_0 <- function(this) {
        JR.send(this$gl10, "jm_glPopMatrix_0")
}
JR.defineMethod(JOGL10.jclass, "jm_glPopMatrix_0", JOGL10.jvm_glPopMatrix_0)

JOGL10.jvm_glPushMatrix_0 <- function(this) {
        JR.send(this$gl10, "jm_glPushMatrix_0")
}
JR.defineMethod(JOGL10.jclass, "jm_glPushMatrix_0", JOGL10.jvm_glPushMatrix_0)

JOGL10.jvm_glReadPixels_7 <- function(this, x, y, width, height, format, type, pixels) {
        JR.send(this$gl10, "jm_glReadPixels_7", x, y, width, height, format, type, pixels)
}
JR.defineMethod(JOGL10.jclass, "jm_glReadPixels_7", JOGL10.jvm_glReadPixels_7)

JOGL10.jvm_glRotatef_4 <- function(this, angle, x, y, z) {
        JR.send(this$gl10, "jm_glRotatef_4", angle, x, y, z)
}
JR.defineMethod(JOGL10.jclass, "jm_glRotatef_4", JOGL10.jvm_glRotatef_4)

JOGL10.jvm_glRotatex_4 <- function(this, angle, x, y, z) {
        JR.send(this$gl10, "jm_glRotatef_4", angle, x, y, z)
}
JR.defineMethod(JOGL10.jclass, "jm_glRotatex_4", JOGL10.jvm_glRotatex_4)

JOGL10.jvm_glSampleCoverage_2 <- function(this, value, invert) {
        JR.send(this$gl10, "jm_glSampleCoverage_2", value, invert)
}
JR.defineMethod(JOGL10.jclass, "jm_glSampleCoverage_2", JOGL10.jvm_glSampleCoverage_2)

JOGL10.jvm_glScalef_3 <- function(this, x, y, z) {
        JR.send(this$gl10, "jm_glScalef_3", x, y, z)
}
JR.defineMethod(JOGL10.jclass, "jm_glScalef_3", JOGL10.jvm_glScalef_3)

JOGL10.jvm_glScalex_3 <- function(this, x, y, z) {
        JR.send(this$gl10, "jm_glScalef_3", x, y, z)
}
JR.defineMethod(JOGL10.jclass, "jm_glScalex_3", JOGL10.jvm_glScalex_3)

JOGL10.jvm_glScissor_4 <- function(this, x, y, width, height) {
        JR.send(this$gl10, "jm_glScissor_4", x, y, width, height)
}
JR.defineMethod(JOGL10.jclass, "jm_glScissor_4", JOGL10.jvm_glScissor_4)

JOGL10.jvm_glShadeModel_1 <- function(this, mode) {
        JR.send(this$gl10, "jm_glShadeModel_1", mode)
}
JR.defineMethod(JOGL10.jclass, "jm_glShadeModel_1", JOGL10.jvm_glShadeModel_1)

JOGL10.jvm_glStencilFunc_3 <- function(this, func, ref, mask) {
        JR.send(this$gl10, "jm_glStencilFunc_3", func, ref, mask)
}
JR.defineMethod(JOGL10.jclass, "jm_glStencilFunc_3", JOGL10.jvm_glStencilFunc_3)

JOGL10.jvm_glStencilMask_1 <- function(this, mask) {
        JR.send(this$gl10, "jm_glStencilMask_1", mask)
}
JR.defineMethod(JOGL10.jclass, "jm_glStencilMask_1", JOGL10.jvm_glStencilMask_1)

JOGL10.jvm_glStencilOp_3 <- function(this, fail, zfail, zpass) {
        JR.send(this$gl10, "jm_glStencilOp_3", fail, zfail, zpass)
}
JR.defineMethod(JOGL10.jclass, "jm_glStencilOp_3", JOGL10.jvm_glStencilOp_3)

JOGL10.jvm_glTexCoordPointer_4 <- function(this, size, type, stride, pointer) {
        JR.send(this$gl10, "jm_glTexCoordPointer_4", size, type, stride, pointer)
}
JR.defineMethod(JOGL10.jclass, "jm_glTexCoordPointer_4", JOGL10.jvm_glTexCoordPointer_4)

JOGL10.jvm_glTexEnvf_3 <- function(this, target, pname, param) {
        JR.send(this$gl10, "jm_glTexEnvf_3", target, pname, param)
}
JR.defineMethod(JOGL10.jclass, "jm_glTexEnvf_3", JOGL10.jvm_glTexEnvf_3)

JOGL10.jvm_glTexEnvfv_4 <- function(this, target, pname, params, offset) {
        JR.send(this$gl10, "jm_glTexEnvfv_4", target, pname, params, offset)
}
JR.defineMethod(JOGL10.jclass, "jm_glTexEnvfv_4", JOGL10.jvm_glTexEnvfv_4)

JOGL10.jvm_glTexEnvfv_3 <- function(this, target, pname, params) {
        JR.send(this$gl10, "jm_glTexEnvfv_3", target, pname, params)
}
JR.defineMethod(JOGL10.jclass, "jm_glTexEnvfv_3", JOGL10.jvm_glTexEnvfv_3)

JOGL10.jvm_glTexImage2D_9 <- function(this, target, level, internalformat, width, height, border, format, type, pixels) {
        JR.send(this$gl10, "jm_glTexImage2D_9", target, level, internalformat, width, height, border, format, type, pixels)
}
JR.defineMethod(JOGL10.jclass, "jm_glTexImage2D_9", JOGL10.jvm_glTexImage2D_9)

JOGL10.jvm_glTexParameterf_3 <- function(this, target, pname, param) {
        JR.send(this$gl10, "jm_glTexParameterf_3", target, pname, param)
}
JR.defineMethod(JOGL10.jclass, "jm_glTexParameterf_3", JOGL10.jvm_glTexParameterf_3)

JOGL10.jvm_glTexParameteri_3 <- function(this, target, pname, param) {
        JR.send(this$gl10, "jm_glTexParameteri_3", target, pname, param)
}
JR.defineMethod(JOGL10.jclass, "jm_glTexParameteri_3", JOGL10.jvm_glTexParameteri_3)

JOGL10.jvm_glTexSubImage2D_9 <- function(this, target, level, xoffset, yoffset, width, height, format, type, pixels) {
        JR.send(this$gl10, "jm_glTexSubImage2D_9", target, level, xoffset, yoffset, width, height, format, type, pixels)
}
JR.defineMethod(JOGL10.jclass, "jm_glTexSubImage2D_9", JOGL10.jvm_glTexSubImage2D_9)

JOGL10.jvm_glTranslatef_3 <- function(this, x, y, z) {
        JR.send(this$gl10, "jm_glTranslatef_3", x, y, z)
}
JR.defineMethod(JOGL10.jclass, "jm_glTranslatef_3", JOGL10.jvm_glTranslatef_3)

JOGL10.jvm_glVertexPointer_4 <- function(this, size, type, stride, pointer) {
        JR.send(this$gl10, "jm_glVertexPointer_4", size, type, stride, pointer)
}
JR.defineMethod(JOGL10.jclass, "jm_glVertexPointer_4", JOGL10.jvm_glVertexPointer_4)

JOGL10.jvm_glViewport_4 <- function(this, x, y, width, height) {
        JR.send(this$gl10, "jm_glViewport_4", x, y, width, height)
}
JR.defineMethod(JOGL10.jclass, "jm_glViewport_4", JOGL10.jvm_glViewport_4)

JOGL10.jvm_glBegin_1 <- function(this, i) {
        JR.send(this$gl10, "jm_glBegin_1", i)
}
JR.defineMethod(JOGL10.jclass, "jm_glBegin_1", JOGL10.jvm_glBegin_1)

JOGL10.jvm_glEnd_0 <- function(this) {
        JR.send(this$gl10, "jm_glEnd_0")
}
JR.defineMethod(JOGL10.jclass, "jm_glEnd_0", JOGL10.jvm_glEnd_0)

JOGL10.jvm_glVertex3f_3 <- function(this, f, f2, f3) {
        JR.send(this$gl10, "jm_glVertex3f_3", f, f2, f3)
}
JR.defineMethod(JOGL10.jclass, "jm_glVertex3f_3", JOGL10.jvm_glVertex3f_3)

JOGL10.jvm_glPolygonMode_2 <- function(this, i, i1) {
        JR.send(this$gl10, "jm_glPolygonMode_2", i, i1)
}
JR.defineMethod(JOGL10.jclass, "jm_glPolygonMode_2", JOGL10.jvm_glPolygonMode_2)



