# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.device

NullGL10.jclass <- JR.newClass("NullGL10", function() JObject.jclass, function() list(GL10.jclass),
    list(), FALSE)
NullGL10.jcell_NULL_GL10 <- NULL
NullGL10.jclinitDone <- FALSE
NullGL10.jclinit <- function() {
    if (!NullGL10.jclinitDone) {
        NullGL10.jclinitDone <<- TRUE
        NullGL10.jcell_NULL_GL10 <<- NullGL10.jnew_0()
    }
    invisible(NULL)
}
NullGL10.jstatic_NULL_GL10 <- function() { NullGL10.jclinit(); NullGL10.jcell_NULL_GL10 }
NullGL10.jsetstatic_NULL_GL10 <- function(jvalue) { NullGL10.jclinit(); NullGL10.jcell_NULL_GL10 <<- jvalue; invisible(jvalue) }

NullGL10.jfields <- function(this) {
    invisible(NULL)
}
NullGL10.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    NullGL10.jfields(this)
    invisible(this)
}
NullGL10.jnew_0 <- function() { this <- JR.newObject(NullGL10.jclass); NullGL10.jinit_0(this); this }

NullGL10.jvm_glActiveTexture_1 <- function(this, texture) {
        return(invisible(NULL))
}
JR.defineMethod(NullGL10.jclass, "jm_glActiveTexture_1", NullGL10.jvm_glActiveTexture_1)

NullGL10.jvm_glAlphaFunc_2 <- function(this, func, ref) {
        return(invisible(NULL))
}
JR.defineMethod(NullGL10.jclass, "jm_glAlphaFunc_2", NullGL10.jvm_glAlphaFunc_2)

NullGL10.jvm_glBindTexture_2 <- function(this, target, texture) {
        return(invisible(NULL))
}
JR.defineMethod(NullGL10.jclass, "jm_glBindTexture_2", NullGL10.jvm_glBindTexture_2)

NullGL10.jvm_glBlendFunc_2 <- function(this, sfactor, dfactor) {
        return(invisible(NULL))
}
JR.defineMethod(NullGL10.jclass, "jm_glBlendFunc_2", NullGL10.jvm_glBlendFunc_2)

NullGL10.jvm_glClear_1 <- function(this, mask) {
        return(invisible(NULL))
}
JR.defineMethod(NullGL10.jclass, "jm_glClear_1", NullGL10.jvm_glClear_1)

NullGL10.jvm_glClearColor_4 <- function(this, red, green, blue, alpha) {
        return(invisible(NULL))
}
JR.defineMethod(NullGL10.jclass, "jm_glClearColor_4", NullGL10.jvm_glClearColor_4)

NullGL10.jvm_glClearDepthf_1 <- function(this, depth) {
        return(invisible(NULL))
}
JR.defineMethod(NullGL10.jclass, "jm_glClearDepthf_1", NullGL10.jvm_glClearDepthf_1)

NullGL10.jvm_glClearStencil_1 <- function(this, s) {
        return(invisible(NULL))
}
JR.defineMethod(NullGL10.jclass, "jm_glClearStencil_1", NullGL10.jvm_glClearStencil_1)

NullGL10.jvm_glClientActiveTexture_1 <- function(this, texture) {
        return(invisible(NULL))
}
JR.defineMethod(NullGL10.jclass, "jm_glClientActiveTexture_1", NullGL10.jvm_glClientActiveTexture_1)

NullGL10.jvm_glColor4f_4 <- function(this, red, green, blue, alpha) {
        return(invisible(NULL))
}
JR.defineMethod(NullGL10.jclass, "jm_glColor4f_4", NullGL10.jvm_glColor4f_4)

NullGL10.jvm_glColorMask_4 <- function(this, red, green, blue, alpha) {
        return(invisible(NULL))
}
JR.defineMethod(NullGL10.jclass, "jm_glColorMask_4", NullGL10.jvm_glColorMask_4)

NullGL10.jvm_glColorPointer_4 <- function(this, size, type, stride, pointer) {
        return(invisible(NULL))
}
JR.defineMethod(NullGL10.jclass, "jm_glColorPointer_4", NullGL10.jvm_glColorPointer_4)

NullGL10.jvm_glCompressedTexImage2D_8 <- function(this, target, level, internalformat, width, height, border, imageSize, data) {
        return(invisible(NULL))
}
JR.defineMethod(NullGL10.jclass, "jm_glCompressedTexImage2D_8", NullGL10.jvm_glCompressedTexImage2D_8)

NullGL10.jvm_glCompressedTexSubImage2D_9 <- function(this, target, level, xoffset, yoffset, width, height, format, imageSize, data) {
        return(invisible(NULL))
}
JR.defineMethod(NullGL10.jclass, "jm_glCompressedTexSubImage2D_9", NullGL10.jvm_glCompressedTexSubImage2D_9)

NullGL10.jvm_glCopyTexImage2D_8 <- function(this, target, level, internalformat, x, y, width, height, border) {
        return(invisible(NULL))
}
JR.defineMethod(NullGL10.jclass, "jm_glCopyTexImage2D_8", NullGL10.jvm_glCopyTexImage2D_8)

NullGL10.jvm_glCopyTexSubImage2D_8 <- function(this, target, level, xoffset, yoffset, x, y, width, height) {
        return(invisible(NULL))
}
JR.defineMethod(NullGL10.jclass, "jm_glCopyTexSubImage2D_8", NullGL10.jvm_glCopyTexSubImage2D_8)

NullGL10.jvm_glCullFace_1 <- function(this, mode) {
        return(invisible(NULL))
}
JR.defineMethod(NullGL10.jclass, "jm_glCullFace_1", NullGL10.jvm_glCullFace_1)

NullGL10.jvm_glDeleteTextures_3 <- function(this, n, textures, offset) {
        return(invisible(NULL))
}
JR.defineMethod(NullGL10.jclass, "jm_glDeleteTextures_3", NullGL10.jvm_glDeleteTextures_3)

NullGL10.jvm_glDeleteTextures_2 <- function(this, n, textures) {
        return(invisible(NULL))
}
JR.defineMethod(NullGL10.jclass, "jm_glDeleteTextures_2", NullGL10.jvm_glDeleteTextures_2)

NullGL10.jvm_glDepthFunc_1 <- function(this, func) {
        return(invisible(NULL))
}
JR.defineMethod(NullGL10.jclass, "jm_glDepthFunc_1", NullGL10.jvm_glDepthFunc_1)

NullGL10.jvm_glDepthMask_1 <- function(this, flag) {
        return(invisible(NULL))
}
JR.defineMethod(NullGL10.jclass, "jm_glDepthMask_1", NullGL10.jvm_glDepthMask_1)

NullGL10.jvm_glDepthRangef_2 <- function(this, zNear, zFar) {
        return(invisible(NULL))
}
JR.defineMethod(NullGL10.jclass, "jm_glDepthRangef_2", NullGL10.jvm_glDepthRangef_2)

NullGL10.jvm_glDisable_1 <- function(this, cap) {
        return(invisible(NULL))
}
JR.defineMethod(NullGL10.jclass, "jm_glDisable_1", NullGL10.jvm_glDisable_1)

NullGL10.jvm_glDisableClientState_1 <- function(this, array) {
        return(invisible(NULL))
}
JR.defineMethod(NullGL10.jclass, "jm_glDisableClientState_1", NullGL10.jvm_glDisableClientState_1)

NullGL10.jvm_glDrawArrays_3 <- function(this, mode, first, count) {
        return(invisible(NULL))
}
JR.defineMethod(NullGL10.jclass, "jm_glDrawArrays_3", NullGL10.jvm_glDrawArrays_3)

NullGL10.jvm_glDrawElements_4 <- function(this, mode, count, type, indices) {
        return(invisible(NULL))
}
JR.defineMethod(NullGL10.jclass, "jm_glDrawElements_4", NullGL10.jvm_glDrawElements_4)

NullGL10.jvm_glEnable_1 <- function(this, cap) {
        return(invisible(NULL))
}
JR.defineMethod(NullGL10.jclass, "jm_glEnable_1", NullGL10.jvm_glEnable_1)

NullGL10.jvm_glEnableClientState_1 <- function(this, array) {
        return(invisible(NULL))
}
JR.defineMethod(NullGL10.jclass, "jm_glEnableClientState_1", NullGL10.jvm_glEnableClientState_1)

NullGL10.jvm_glFinish_0 <- function(this) {
        return(invisible(NULL))
}
JR.defineMethod(NullGL10.jclass, "jm_glFinish_0", NullGL10.jvm_glFinish_0)

NullGL10.jvm_glFlush_0 <- function(this) {
        return(invisible(NULL))
}
JR.defineMethod(NullGL10.jclass, "jm_glFlush_0", NullGL10.jvm_glFlush_0)

NullGL10.jvm_glFogf_2 <- function(this, pname, param) {
        return(invisible(NULL))
}
JR.defineMethod(NullGL10.jclass, "jm_glFogf_2", NullGL10.jvm_glFogf_2)

NullGL10.jvm_glFogfv_3 <- function(this, pname, params, offset) {
        return(invisible(NULL))
}
JR.defineMethod(NullGL10.jclass, "jm_glFogfv_3", NullGL10.jvm_glFogfv_3)

NullGL10.jvm_glFogfv_2 <- function(this, pname, params) {
        return(invisible(NULL))
}
JR.defineMethod(NullGL10.jclass, "jm_glFogfv_2", NullGL10.jvm_glFogfv_2)

NullGL10.jvm_glFrontFace_1 <- function(this, mode) {
        return(invisible(NULL))
}
JR.defineMethod(NullGL10.jclass, "jm_glFrontFace_1", NullGL10.jvm_glFrontFace_1)

NullGL10.jvm_glFrustumf_6 <- function(this, left, right, bottom, top, zNear, zFar) {
        return(invisible(NULL))
}
JR.defineMethod(NullGL10.jclass, "jm_glFrustumf_6", NullGL10.jvm_glFrustumf_6)

NullGL10.jvm_glGenTextures_3 <- function(this, n, textures, offset) {
        return(invisible(NULL))
}
JR.defineMethod(NullGL10.jclass, "jm_glGenTextures_3", NullGL10.jvm_glGenTextures_3)

NullGL10.jvm_glGenTextures_2 <- function(this, n, textures) {
        return(invisible(NULL))
}
JR.defineMethod(NullGL10.jclass, "jm_glGenTextures_2", NullGL10.jvm_glGenTextures_2)

NullGL10.jvm_glGetError_0 <- function(this) {
        return(0)
}
JR.defineMethod(NullGL10.jclass, "jm_glGetError_0", NullGL10.jvm_glGetError_0)

NullGL10.jvm_glGetIntegerv_3 <- function(this, pname, params, offset) {
        return(invisible(NULL))
}
JR.defineMethod(NullGL10.jclass, "jm_glGetIntegerv_3", NullGL10.jvm_glGetIntegerv_3)

NullGL10.jvm_glGetIntegerv_2 <- function(this, pname, params) {
        return(invisible(NULL))
}
JR.defineMethod(NullGL10.jclass, "jm_glGetIntegerv_2", NullGL10.jvm_glGetIntegerv_2)

NullGL10.jvm_glGetString_1 <- function(this, name) {
        return(JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
}
JR.defineMethod(NullGL10.jclass, "jm_glGetString_1", NullGL10.jvm_glGetString_1)

NullGL10.jvm_glHint_2 <- function(this, target, mode) {
        return(invisible(NULL))
}
JR.defineMethod(NullGL10.jclass, "jm_glHint_2", NullGL10.jvm_glHint_2)

NullGL10.jvm_glLightModelf_2 <- function(this, pname, param) {
        return(invisible(NULL))
}
JR.defineMethod(NullGL10.jclass, "jm_glLightModelf_2", NullGL10.jvm_glLightModelf_2)

NullGL10.jvm_glLightModelfv_3 <- function(this, pname, params, offset) {
        return(invisible(NULL))
}
JR.defineMethod(NullGL10.jclass, "jm_glLightModelfv_3", NullGL10.jvm_glLightModelfv_3)

NullGL10.jvm_glLightModelfv_2 <- function(this, pname, params) {
        return(invisible(NULL))
}
JR.defineMethod(NullGL10.jclass, "jm_glLightModelfv_2", NullGL10.jvm_glLightModelfv_2)

NullGL10.jvm_glLightf_3 <- function(this, light, pname, param) {
        return(invisible(NULL))
}
JR.defineMethod(NullGL10.jclass, "jm_glLightf_3", NullGL10.jvm_glLightf_3)

NullGL10.jvm_glLightfv_4 <- function(this, light, pname, params, offset) {
        return(invisible(NULL))
}
JR.defineMethod(NullGL10.jclass, "jm_glLightfv_4", NullGL10.jvm_glLightfv_4)

NullGL10.jvm_glLightfv_3 <- function(this, light, pname, params) {
        return(invisible(NULL))
}
JR.defineMethod(NullGL10.jclass, "jm_glLightfv_3", NullGL10.jvm_glLightfv_3)

NullGL10.jvm_glLineWidth_1 <- function(this, width) {
        return(invisible(NULL))
}
JR.defineMethod(NullGL10.jclass, "jm_glLineWidth_1", NullGL10.jvm_glLineWidth_1)

NullGL10.jvm_glLoadIdentity_0 <- function(this) {
        return(invisible(NULL))
}
JR.defineMethod(NullGL10.jclass, "jm_glLoadIdentity_0", NullGL10.jvm_glLoadIdentity_0)

NullGL10.jvm_glLoadMatrixf_2 <- function(this, m, offset) {
        return(invisible(NULL))
}
JR.defineMethod(NullGL10.jclass, "jm_glLoadMatrixf_2", NullGL10.jvm_glLoadMatrixf_2)

NullGL10.jvm_glLoadMatrixf_1 <- function(this, m) {
        return(invisible(NULL))
}
JR.defineMethod(NullGL10.jclass, "jm_glLoadMatrixf_1", NullGL10.jvm_glLoadMatrixf_1)

NullGL10.jvm_glLogicOp_1 <- function(this, opcode) {
        return(invisible(NULL))
}
JR.defineMethod(NullGL10.jclass, "jm_glLogicOp_1", NullGL10.jvm_glLogicOp_1)

NullGL10.jvm_glMaterialf_3 <- function(this, face, pname, param) {
        return(invisible(NULL))
}
JR.defineMethod(NullGL10.jclass, "jm_glMaterialf_3", NullGL10.jvm_glMaterialf_3)

NullGL10.jvm_glMaterialfv_4 <- function(this, face, pname, params, offset) {
        return(invisible(NULL))
}
JR.defineMethod(NullGL10.jclass, "jm_glMaterialfv_4", NullGL10.jvm_glMaterialfv_4)

NullGL10.jvm_glMaterialfv_3 <- function(this, face, pname, params) {
        return(invisible(NULL))
}
JR.defineMethod(NullGL10.jclass, "jm_glMaterialfv_3", NullGL10.jvm_glMaterialfv_3)

NullGL10.jvm_glMatrixMode_1 <- function(this, mode) {
        return(invisible(NULL))
}
JR.defineMethod(NullGL10.jclass, "jm_glMatrixMode_1", NullGL10.jvm_glMatrixMode_1)

NullGL10.jvm_glMultMatrixf_2 <- function(this, m, offset) {
        return(invisible(NULL))
}
JR.defineMethod(NullGL10.jclass, "jm_glMultMatrixf_2", NullGL10.jvm_glMultMatrixf_2)

NullGL10.jvm_glMultMatrixf_1 <- function(this, m) {
        return(invisible(NULL))
}
JR.defineMethod(NullGL10.jclass, "jm_glMultMatrixf_1", NullGL10.jvm_glMultMatrixf_1)

NullGL10.jvm_glMultiTexCoord4f_5 <- function(this, target, s, t, r, q) {
        return(invisible(NULL))
}
JR.defineMethod(NullGL10.jclass, "jm_glMultiTexCoord4f_5", NullGL10.jvm_glMultiTexCoord4f_5)

NullGL10.jvm_glNormal3f_3 <- function(this, nx, ny, nz) {
        return(invisible(NULL))
}
JR.defineMethod(NullGL10.jclass, "jm_glNormal3f_3", NullGL10.jvm_glNormal3f_3)

NullGL10.jvm_glNormalPointer_3 <- function(this, type, stride, pointer) {
        return(invisible(NULL))
}
JR.defineMethod(NullGL10.jclass, "jm_glNormalPointer_3", NullGL10.jvm_glNormalPointer_3)

NullGL10.jvm_glOrthof_6 <- function(this, left, right, bottom, top, zNear, zFar) {
        return(invisible(NULL))
}
JR.defineMethod(NullGL10.jclass, "jm_glOrthof_6", NullGL10.jvm_glOrthof_6)

NullGL10.jvm_glPixelStorei_2 <- function(this, pname, param) {
        return(invisible(NULL))
}
JR.defineMethod(NullGL10.jclass, "jm_glPixelStorei_2", NullGL10.jvm_glPixelStorei_2)

NullGL10.jvm_glPointSize_1 <- function(this, size) {
        return(invisible(NULL))
}
JR.defineMethod(NullGL10.jclass, "jm_glPointSize_1", NullGL10.jvm_glPointSize_1)

NullGL10.jvm_glPolygonOffset_2 <- function(this, factor, units) {
        return(invisible(NULL))
}
JR.defineMethod(NullGL10.jclass, "jm_glPolygonOffset_2", NullGL10.jvm_glPolygonOffset_2)

NullGL10.jvm_glPopMatrix_0 <- function(this) {
        return(invisible(NULL))
}
JR.defineMethod(NullGL10.jclass, "jm_glPopMatrix_0", NullGL10.jvm_glPopMatrix_0)

NullGL10.jvm_glPushMatrix_0 <- function(this) {
        return(invisible(NULL))
}
JR.defineMethod(NullGL10.jclass, "jm_glPushMatrix_0", NullGL10.jvm_glPushMatrix_0)

NullGL10.jvm_glReadPixels_7 <- function(this, x, y, width, height, format, type, pixels) {
        return(invisible(NULL))
}
JR.defineMethod(NullGL10.jclass, "jm_glReadPixels_7", NullGL10.jvm_glReadPixels_7)

NullGL10.jvm_glRotatef_4 <- function(this, angle, x, y, z) {
        return(invisible(NULL))
}
JR.defineMethod(NullGL10.jclass, "jm_glRotatef_4", NullGL10.jvm_glRotatef_4)

NullGL10.jvm_glRotatex_4 <- function(this, angle, x, y, z) {
        return(invisible(NULL))
}
JR.defineMethod(NullGL10.jclass, "jm_glRotatex_4", NullGL10.jvm_glRotatex_4)

NullGL10.jvm_glSampleCoverage_2 <- function(this, value, invert) {
        return(invisible(NULL))
}
JR.defineMethod(NullGL10.jclass, "jm_glSampleCoverage_2", NullGL10.jvm_glSampleCoverage_2)

NullGL10.jvm_glScalef_3 <- function(this, x, y, z) {
        return(invisible(NULL))
}
JR.defineMethod(NullGL10.jclass, "jm_glScalef_3", NullGL10.jvm_glScalef_3)

NullGL10.jvm_glScalex_3 <- function(this, x, y, z) {
        return(invisible(NULL))
}
JR.defineMethod(NullGL10.jclass, "jm_glScalex_3", NullGL10.jvm_glScalex_3)

NullGL10.jvm_glScissor_4 <- function(this, x, y, width, height) {
        return(invisible(NULL))
}
JR.defineMethod(NullGL10.jclass, "jm_glScissor_4", NullGL10.jvm_glScissor_4)

NullGL10.jvm_glShadeModel_1 <- function(this, mode) {
        return(invisible(NULL))
}
JR.defineMethod(NullGL10.jclass, "jm_glShadeModel_1", NullGL10.jvm_glShadeModel_1)

NullGL10.jvm_glStencilFunc_3 <- function(this, func, ref, mask) {
        return(invisible(NULL))
}
JR.defineMethod(NullGL10.jclass, "jm_glStencilFunc_3", NullGL10.jvm_glStencilFunc_3)

NullGL10.jvm_glStencilMask_1 <- function(this, mask) {
        return(invisible(NULL))
}
JR.defineMethod(NullGL10.jclass, "jm_glStencilMask_1", NullGL10.jvm_glStencilMask_1)

NullGL10.jvm_glStencilOp_3 <- function(this, fail, zfail, zpass) {
        return(invisible(NULL))
}
JR.defineMethod(NullGL10.jclass, "jm_glStencilOp_3", NullGL10.jvm_glStencilOp_3)

NullGL10.jvm_glTexCoordPointer_4 <- function(this, size, type, stride, pointer) {
        return(invisible(NULL))
}
JR.defineMethod(NullGL10.jclass, "jm_glTexCoordPointer_4", NullGL10.jvm_glTexCoordPointer_4)

NullGL10.jvm_glTexEnvf_3 <- function(this, target, pname, param) {
        return(invisible(NULL))
}
JR.defineMethod(NullGL10.jclass, "jm_glTexEnvf_3", NullGL10.jvm_glTexEnvf_3)

NullGL10.jvm_glTexEnvfv_4 <- function(this, target, pname, params, offset) {
        return(invisible(NULL))
}
JR.defineMethod(NullGL10.jclass, "jm_glTexEnvfv_4", NullGL10.jvm_glTexEnvfv_4)

NullGL10.jvm_glTexEnvfv_3 <- function(this, target, pname, params) {
        return(invisible(NULL))
}
JR.defineMethod(NullGL10.jclass, "jm_glTexEnvfv_3", NullGL10.jvm_glTexEnvfv_3)

NullGL10.jvm_glTexImage2D_9 <- function(this, target, level, internalformat, width, height, border, format, type, pixels) {
        return(invisible(NULL))
}
JR.defineMethod(NullGL10.jclass, "jm_glTexImage2D_9", NullGL10.jvm_glTexImage2D_9)

NullGL10.jvm_glTexParameterf_3 <- function(this, target, pname, param) {
        return(invisible(NULL))
}
JR.defineMethod(NullGL10.jclass, "jm_glTexParameterf_3", NullGL10.jvm_glTexParameterf_3)

NullGL10.jvm_glTexParameteri_3 <- function(this, target, pname, param) {
        return(invisible(NULL))
}
JR.defineMethod(NullGL10.jclass, "jm_glTexParameteri_3", NullGL10.jvm_glTexParameteri_3)

NullGL10.jvm_glTexSubImage2D_9 <- function(this, target, level, xoffset, yoffset, width, height, format, type, pixels) {
        return(invisible(NULL))
}
JR.defineMethod(NullGL10.jclass, "jm_glTexSubImage2D_9", NullGL10.jvm_glTexSubImage2D_9)

NullGL10.jvm_glTranslatef_3 <- function(this, x, y, z) {
        return(invisible(NULL))
}
JR.defineMethod(NullGL10.jclass, "jm_glTranslatef_3", NullGL10.jvm_glTranslatef_3)

NullGL10.jvm_glVertexPointer_4 <- function(this, size, type, stride, pointer) {
        return(invisible(NULL))
}
JR.defineMethod(NullGL10.jclass, "jm_glVertexPointer_4", NullGL10.jvm_glVertexPointer_4)

NullGL10.jvm_glViewport_4 <- function(this, x, y, width, height) {
        return(invisible(NULL))
}
JR.defineMethod(NullGL10.jclass, "jm_glViewport_4", NullGL10.jvm_glViewport_4)

NullGL10.jvm_glBegin_1 <- function(this, i) {
        return(invisible(NULL))
}
JR.defineMethod(NullGL10.jclass, "jm_glBegin_1", NullGL10.jvm_glBegin_1)

NullGL10.jvm_glEnd_0 <- function(this) {
        return(invisible(NULL))
}
JR.defineMethod(NullGL10.jclass, "jm_glEnd_0", NullGL10.jvm_glEnd_0)

NullGL10.jvm_glVertex3f_3 <- function(this, f, f2, f3) {
        return(invisible(NULL))
}
JR.defineMethod(NullGL10.jclass, "jm_glVertex3f_3", NullGL10.jvm_glVertex3f_3)

NullGL10.jvm_glPolygonMode_2 <- function(this, i, i1) {
        return(invisible(NULL))
}
JR.defineMethod(NullGL10.jclass, "jm_glPolygonMode_2", NullGL10.jvm_glPolygonMode_2)



