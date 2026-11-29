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

#JOGLEToKhronosGL11
JOGL11.jclass <- JR.newClass("JOGL11", function() JOGL10.jclass, function() list(GL11.jclass),
    list(gl11 = NULL), FALSE)
JOGL11.jclinitDone <- FALSE
JOGL11.jclinit <- function() {
    if (!JOGL11.jclinitDone) {
        JOGL11.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

JOGL11.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

JOGL11.jinit_1 <- function(this, gl) {
        JOGL11.jinit_2(this, gl, gl)
    invisible(this)
}
JOGL11.jnew_1 <- function(jp1) { this <- JR.newObject(JOGL11.jclass); JOGL11.jinit_1(this, jp1); this }

JOGL11.jinit_2 <- function(this, gl, gl2) {
        JOGL10.jinit_2(this, gl, gl2)
        JOGL11.jfields(this)
        this$gl11 <- JR.send(this, "jm_getJOGLGL_0")
    invisible(this)
}
JOGL11.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(JOGL11.jclass); JOGL11.jinit_2(this, jp1, jp2); this }

JOGL11.jvm_glBindBuffer_2 <- function(this, target, buffer) {
        JR.send(this$gl11, "jm_glBindBuffer_2", target, buffer)
}
JR.defineMethod(JOGL11.jclass, "jm_glBindBuffer_2", JOGL11.jvm_glBindBuffer_2)

JOGL11.jvm_glBufferData_4 <- function(this, target, size, data, usage) {
        JR.send(this$gl11, "jm_glBufferData_4", target, size, data, usage)
}
JR.defineMethod(JOGL11.jclass, "jm_glBufferData_4", JOGL11.jvm_glBufferData_4)

JOGL11.jvm_glBufferSubData_4 <- function(this, target, offset, size, data) {
        JR.send(this$gl11, "jm_glBufferSubData_4", target, offset, size, data)
}
JR.defineMethod(JOGL11.jclass, "jm_glBufferSubData_4", JOGL11.jvm_glBufferSubData_4)

JOGL11.jvm_glClipPlanef_3 <- function(this, plane, equation, offset) {
        JR.send(this$gl11, "jm_glClipPlanef_3", plane, equation, offset)
}
JR.defineMethod(JOGL11.jclass, "jm_glClipPlanef_3", JOGL11.jvm_glClipPlanef_3)

JOGL11.jvm_glClipPlanef_2 <- function(this, plane, equation) {
        JR.send(this$gl11, "jm_glClipPlanef_2", plane, equation)
}
JR.defineMethod(JOGL11.jclass, "jm_glClipPlanef_2", JOGL11.jvm_glClipPlanef_2)

JOGL11.jvm_glColor4ub_4 <- function(this, red, green, blue, alpha) {
        JR.send(this$gl11, "jm_glColor4ub_4", red, green, blue, alpha)
}
JR.defineMethod(JOGL11.jclass, "jm_glColor4ub_4", JOGL11.jvm_glColor4ub_4)

JOGL11.jvm_glColorPointer_4 <- function(this, size, type, stride, offset) {
        JR.send(this$gl11, "jm_glColorPointer_4", size, type, stride, offset)
}
JR.defineMethod(JOGL11.jclass, "jm_glColorPointer_4", JOGL11.jvm_glColorPointer_4)

JOGL11.jvm_glDeleteBuffers_3 <- function(this, n, buffers, offset) {
        JR.send(this$gl11, "jm_glDeleteBuffers_3", n, buffers, offset)
}
JR.defineMethod(JOGL11.jclass, "jm_glDeleteBuffers_3", JOGL11.jvm_glDeleteBuffers_3)

JOGL11.jvm_glDeleteBuffers_2 <- function(this, n, buffers) {
        JR.send(this$gl11, "jm_glDeleteBuffers_2", n, buffers)
}
JR.defineMethod(JOGL11.jclass, "jm_glDeleteBuffers_2", JOGL11.jvm_glDeleteBuffers_2)

JOGL11.jvm_glDrawElements_4 <- function(this, mode, count, type, offset) {
        JR.send(this$gl11, "jm_glDrawElements_4", mode, count, type, offset)
}
JR.defineMethod(JOGL11.jclass, "jm_glDrawElements_4", JOGL11.jvm_glDrawElements_4)

JOGL11.jvm_glGenBuffers_3 <- function(this, n, buffers, offset) {
        JR.send(this$gl11, "jm_glGenBuffers_3", n, buffers, offset)
}
JR.defineMethod(JOGL11.jclass, "jm_glGenBuffers_3", JOGL11.jvm_glGenBuffers_3)

JOGL11.jvm_glGenBuffers_2 <- function(this, n, buffers) {
        JR.send(this$gl11, "jm_glGenBuffers_2", n, buffers)
}
JR.defineMethod(JOGL11.jclass, "jm_glGenBuffers_2", JOGL11.jvm_glGenBuffers_2)

JOGL11.jvm_glGetBufferParameteriv_4 <- function(this, target, pname, params, offset) {
        JR.send(this$gl11, "jm_glGetBufferParameteriv_4", target, pname, params, offset)
}
JR.defineMethod(JOGL11.jclass, "jm_glGetBufferParameteriv_4", JOGL11.jvm_glGetBufferParameteriv_4)

JOGL11.jvm_glGetBufferParameteriv_3 <- function(this, target, pname, params) {
        JR.send(this$gl11, "jm_glGetBufferParameteriv_3", target, pname, params)
}
JR.defineMethod(JOGL11.jclass, "jm_glGetBufferParameteriv_3", JOGL11.jvm_glGetBufferParameteriv_3)

JOGL11.jvm_glGetClipPlanef_3 <- function(this, pname, eqn, offset) {
        JR.send(this$gl11, "jm_glGetClipPlanef_3", pname, eqn, offset)
}
JR.defineMethod(JOGL11.jclass, "jm_glGetClipPlanef_3", JOGL11.jvm_glGetClipPlanef_3)

JOGL11.jvm_glGetClipPlanef_2 <- function(this, pname, eqn) {
        JR.send(this$gl11, "jm_glGetClipPlanef_2", pname, eqn)
}
JR.defineMethod(JOGL11.jclass, "jm_glGetClipPlanef_2", JOGL11.jvm_glGetClipPlanef_2)

JOGL11.jvm_glGetFloatv_3 <- function(this, pname, params, offset) {
        JR.send(this$gl11, "jm_glGetFloatv_3", pname, params, offset)
}
JR.defineMethod(JOGL11.jclass, "jm_glGetFloatv_3", JOGL11.jvm_glGetFloatv_3)

JOGL11.jvm_glGetFloatv_2 <- function(this, pname, params) {
        JR.send(this$gl11, "jm_glGetFloatv_2", pname, params)
}
JR.defineMethod(JOGL11.jclass, "jm_glGetFloatv_2", JOGL11.jvm_glGetFloatv_2)

JOGL11.jvm_glGetLightfv_4 <- function(this, light, pname, params, offset) {
        JR.send(this$gl11, "jm_glGetLightfv_4", light, pname, params, offset)
}
JR.defineMethod(JOGL11.jclass, "jm_glGetLightfv_4", JOGL11.jvm_glGetLightfv_4)

JOGL11.jvm_glGetLightfv_3 <- function(this, light, pname, params) {
        JR.send(this$gl11, "jm_glGetLightfv_3", light, pname, params)
}
JR.defineMethod(JOGL11.jclass, "jm_glGetLightfv_3", JOGL11.jvm_glGetLightfv_3)

JOGL11.jvm_glGetMaterialfv_4 <- function(this, face, pname, params, offset) {
        JR.send(this$gl11, "jm_glGetMaterialfv_4", face, pname, params, offset)
}
JR.defineMethod(JOGL11.jclass, "jm_glGetMaterialfv_4", JOGL11.jvm_glGetMaterialfv_4)

JOGL11.jvm_glGetMaterialfv_3 <- function(this, face, pname, params) {
        JR.send(this$gl11, "jm_glGetMaterialfv_3", face, pname, params)
}
JR.defineMethod(JOGL11.jclass, "jm_glGetMaterialfv_3", JOGL11.jvm_glGetMaterialfv_3)

JOGL11.jvm_glGetTexEnviv_4 <- function(this, env, pname, params, offset) {
        JR.send(this$gl11, "jm_glGetTexEnviv_4", env, pname, params, offset)
}
JR.defineMethod(JOGL11.jclass, "jm_glGetTexEnviv_4", JOGL11.jvm_glGetTexEnviv_4)

JOGL11.jvm_glGetTexEnviv_3 <- function(this, env, pname, params) {
        JR.send(this$gl11, "jm_glGetTexEnviv_3", env, pname, params)
}
JR.defineMethod(JOGL11.jclass, "jm_glGetTexEnviv_3", JOGL11.jvm_glGetTexEnviv_3)

JOGL11.jvm_glGetTexParameterfv_4 <- function(this, target, pname, params, offset) {
        JR.send(this$gl11, "jm_glGetTexParameterfv_4", target, pname, params, offset)
}
JR.defineMethod(JOGL11.jclass, "jm_glGetTexParameterfv_4", JOGL11.jvm_glGetTexParameterfv_4)

JOGL11.jvm_glGetTexParameterfv_3 <- function(this, target, pname, params) {
        JR.send(this$gl11, "jm_glGetTexParameterfv_3", target, pname, params)
}
JR.defineMethod(JOGL11.jclass, "jm_glGetTexParameterfv_3", JOGL11.jvm_glGetTexParameterfv_3)

JOGL11.jvm_glGetTexParameteriv_4 <- function(this, target, pname, params, offset) {
        JR.send(this$gl11, "jm_glGetTexParameteriv_4", target, pname, params, offset)
}
JR.defineMethod(JOGL11.jclass, "jm_glGetTexParameteriv_4", JOGL11.jvm_glGetTexParameteriv_4)

JOGL11.jvm_glGetTexParameteriv_3 <- function(this, target, pname, params) {
        JR.send(this$gl11, "jm_glGetTexParameteriv_3", target, pname, params)
}
JR.defineMethod(JOGL11.jclass, "jm_glGetTexParameteriv_3", JOGL11.jvm_glGetTexParameteriv_3)

JOGL11.jvm_glIsBuffer_1 <- function(this, buffer) {
        return(JR.send(this$gl11, "jm_glIsBuffer_1", buffer))
}
JR.defineMethod(JOGL11.jclass, "jm_glIsBuffer_1", JOGL11.jvm_glIsBuffer_1)

JOGL11.jvm_glIsEnabled_1 <- function(this, cap) {
        return(JR.send(this$gl11, "jm_glIsEnabled_1", cap))
}
JR.defineMethod(JOGL11.jclass, "jm_glIsEnabled_1", JOGL11.jvm_glIsEnabled_1)

JOGL11.jvm_glIsTexture_1 <- function(this, texture) {
        return(JR.send(this$gl11, "jm_glIsTexture_1", texture))
}
JR.defineMethod(JOGL11.jclass, "jm_glIsTexture_1", JOGL11.jvm_glIsTexture_1)

JOGL11.jvm_glNormalPointer_3 <- function(this, type, stride, offset) {
        JR.send(this$gl11, "jm_glNormalPointer_3", type, stride, offset)
}
JR.defineMethod(JOGL11.jclass, "jm_glNormalPointer_3", JOGL11.jvm_glNormalPointer_3)

JOGL11.jvm_glPointParameterf_2 <- function(this, pname, param) {
        JR.send(this$gl11, "jm_glPointParameterf_2", pname, param)
}
JR.defineMethod(JOGL11.jclass, "jm_glPointParameterf_2", JOGL11.jvm_glPointParameterf_2)

JOGL11.jvm_glPointParameterfv_3 <- function(this, pname, params, offset) {
        JR.send(this$gl11, "jm_glPointParameterfv_3", pname, params, offset)
}
JR.defineMethod(JOGL11.jclass, "jm_glPointParameterfv_3", JOGL11.jvm_glPointParameterfv_3)

JOGL11.jvm_glPointParameterfv_2 <- function(this, pname, params) {
        JR.send(this$gl11, "jm_glPointParameterfv_2", pname, params)
}
JR.defineMethod(JOGL11.jclass, "jm_glPointParameterfv_2", JOGL11.jvm_glPointParameterfv_2)

JOGL11.jvm_glTexCoordPointer_4 <- function(this, size, type, stride, offset) {
        JR.send(this$gl11, "jm_glTexCoordPointer_4", size, type, stride, offset)
}
JR.defineMethod(JOGL11.jclass, "jm_glTexCoordPointer_4", JOGL11.jvm_glTexCoordPointer_4)

JOGL11.jvm_glTexEnvi_3 <- function(this, target, pname, param) {
        JR.send(this$gl11, "jm_glTexEnvi_3", target, pname, param)
}
JR.defineMethod(JOGL11.jclass, "jm_glTexEnvi_3", JOGL11.jvm_glTexEnvi_3)

JOGL11.jvm_glTexEnviv_4 <- function(this, target, pname, params, offset) {
        JR.send(this$gl11, "jm_glTexEnviv_4", target, pname, params, offset)
}
JR.defineMethod(JOGL11.jclass, "jm_glTexEnviv_4", JOGL11.jvm_glTexEnviv_4)

JOGL11.jvm_glTexEnviv_3 <- function(this, target, pname, params) {
        JR.send(this$gl11, "jm_glTexEnviv_3", target, pname, params)
}
JR.defineMethod(JOGL11.jclass, "jm_glTexEnviv_3", JOGL11.jvm_glTexEnviv_3)

JOGL11.jvm_glTexParameterfv_4 <- function(this, target, pname, params, offset) {
        JR.send(this$gl11, "jm_glTexParameterfv_4", target, pname, params, offset)
}
JR.defineMethod(JOGL11.jclass, "jm_glTexParameterfv_4", JOGL11.jvm_glTexParameterfv_4)

JOGL11.jvm_glTexParameterfv_3 <- function(this, target, pname, params) {
        JR.send(this$gl11, "jm_glTexParameterfv_3", target, pname, params)
}
JR.defineMethod(JOGL11.jclass, "jm_glTexParameterfv_3", JOGL11.jvm_glTexParameterfv_3)

JOGL11.jvm_glTexParameteri_3 <- function(this, target, pname, param) {
        JR.send(this$gl11, "jm_glTexParameteri_3", target, pname, param)
}
JR.defineMethod(JOGL11.jclass, "jm_glTexParameteri_3", JOGL11.jvm_glTexParameteri_3)

JOGL11.jvm_glTexParameteriv_4 <- function(this, target, pname, params, offset) {
        JR.send(this$gl11, "jm_glTexParameteriv_4", target, pname, params, offset)
}
JR.defineMethod(JOGL11.jclass, "jm_glTexParameteriv_4", JOGL11.jvm_glTexParameteriv_4)

JOGL11.jvm_glTexParameteriv_3 <- function(this, target, pname, params) {
        JR.send(this$gl11, "jm_glTexParameteriv_3", target, pname, params)
}
JR.defineMethod(JOGL11.jclass, "jm_glTexParameteriv_3", JOGL11.jvm_glTexParameteriv_3)

JOGL11.jvm_glTexParameterxv_4 <- function(this, target, pname, params, offset) {
        JR.send(this$gl11, "jm_glTexParameteriv_4", target, pname, params, offset)
}
JR.defineMethod(JOGL11.jclass, "jm_glTexParameterxv_4", JOGL11.jvm_glTexParameterxv_4)

JOGL11.jvm_glVertexPointer_4 <- function(this, size, type, stride, offset) {
        JR.send(this$gl11, "jm_glVertexPointer_4", size, type, stride, offset)
}
JR.defineMethod(JOGL11.jclass, "jm_glVertexPointer_4", JOGL11.jvm_glVertexPointer_4)



