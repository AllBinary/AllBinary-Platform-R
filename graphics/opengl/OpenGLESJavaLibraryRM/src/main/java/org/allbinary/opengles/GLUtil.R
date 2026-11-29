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

GLUtil.jclass <- JR.newClass("GLUtil", function() JObject.jclass, function() list(),
    list(BYTES_PER_FLOAT = 0, NULL_FLOAT_BUFFER = NULL), FALSE)
GLUtil.jcell_instance <- NULL
GLUtil.jclinitDone <- FALSE
GLUtil.jclinit <- function() {
    if (!GLUtil.jclinitDone) {
        GLUtil.jclinitDone <<- TRUE
        GLUtil.jcell_instance <<- GLUtil.jnew_0()
    }
    invisible(NULL)
}
GLUtil.jstatic_instance <- function() { GLUtil.jclinit(); GLUtil.jcell_instance }
GLUtil.jsetstatic_instance <- function(jvalue) { GLUtil.jclinit(); GLUtil.jcell_instance <<- jvalue; invisible(jvalue) }

GLUtil.jfields <- function(this) {
    this$BYTES_PER_FLOAT <- 4
    this$NULL_FLOAT_BUFFER <- JR.send(ByteBuffer.jm_allocateDirect_1(0), "jm_asFloatBuffer_0")
    invisible(NULL)
}
GLUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    GLUtil.jfields(this)
    invisible(this)
}
GLUtil.jnew_0 <- function() { this <- JR.newObject(GLUtil.jclass); GLUtil.jinit_0(this); this }

GLUtil.jm_getInstance_0 <- function() {
        return(GLUtil.jstatic_instance())
}

GLUtil.jvm_makeFloatBuffer3_3 <- function(this, p_a, p_b, p_c) {
        b <- ByteBuffer.jm_allocateDirect_1(JR.imul(3, this$BYTES_PER_FLOAT))
        JR.send(b, "jm_order_1", ByteOrder.jm_nativeOrder_0())
        buffer <- JR.send(b, "jm_asFloatBuffer_0")
        JR.send(buffer, "jm_put_1", p_a)
        JR.send(buffer, "jm_put_1", p_b)
        JR.send(buffer, "jm_put_1", p_c)
        JR.send(this, "jm_position_2", buffer, 0)
        return(buffer)
}
JR.defineMethod(GLUtil.jclass, "jm_makeFloatBuffer3_3", GLUtil.jvm_makeFloatBuffer3_3)

GLUtil.jvm_makeFloatBuffer4_4 <- function(this, p_a, p_b, p_c, p_d) {
        b <- ByteBuffer.jm_allocateDirect_1(JR.imul(4, this$BYTES_PER_FLOAT))
        JR.send(b, "jm_order_1", ByteOrder.jm_nativeOrder_0())
        buffer <- JR.send(b, "jm_asFloatBuffer_0")
        JR.send(buffer, "jm_put_1", p_a)
        JR.send(buffer, "jm_put_1", p_b)
        JR.send(buffer, "jm_put_1", p_c)
        JR.send(buffer, "jm_put_1", p_d)
        JR.send(this, "jm_position_2", buffer, 0)
        return(buffer)
}
JR.defineMethod(GLUtil.jclass, "jm_makeFloatBuffer4_4", GLUtil.jvm_makeFloatBuffer4_4)

GLUtil.jvm_makeFloatBuffer_1 <- function(this, byteBuffer) {
        b <- ByteBuffer.jm_allocateDirect_1(JR.imul(JR.send(byteBuffer, "jm_limit_0"), this$BYTES_PER_FLOAT))
        JR.send(b, "jm_order_1", ByteOrder.jm_nativeOrder_0())
        buffer <- JR.send(b, "jm_asFloatBuffer_0")
        unsigned <- 0
        v <- 0
        while (JR.send(byteBuffer, "jm_hasRemaining_0")) {
            unsigned <- JR.band((JR.send(byteBuffer, "jm_get_0")), 0xFF)
            v <- (unsigned) / 255
            JR.send(buffer, "jm_put_1", v)
        }
        JR.send(this, "jm_position_2", buffer, 0)
        return(buffer)
}
JR.defineMethod(GLUtil.jclass, "jm_makeFloatBuffer_1", GLUtil.jvm_makeFloatBuffer_1)

GLUtil.jvm_position_2 <- function(this, buffer, newPosition) {
        return(JR.send(buffer, "jm_position_1", newPosition))
}
JR.defineMethod(GLUtil.jclass, "jm_position_2", GLUtil.jvm_position_2)

GLUtil.jvm_rotateUVs_4 <- function(this, uvs, angleDegrees, pivotU, pivotV) {
        angleRad <- Math.jm_toRadians_1(angleDegrees)
        cosA <- Math.jm_cos_1(angleRad)
        sinA <- Math.jm_sin_1(angleRad)
        {
            i <- 0
            while (i < JR.alength(uvs)) {
            u <- JR.aget(uvs, i)
            v <- JR.aget(uvs, JR.i32(i + 1))
            du <- u - pivotU
            dv <- v - pivotV
            ru <- JR.f32((du * cosA - dv * sinA)) + pivotU
            rv <- JR.f32((du * sinA + dv * cosA)) + pivotV
            JR.aset(uvs, i, ru)
            JR.aset(uvs, JR.i32(i + 1), rv)
                i <- JR.i32(i + (2))
            }
        }
}
JR.defineMethod(GLUtil.jclass, "jm_rotateUVs_4", GLUtil.jvm_rotateUVs_4)



