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
# package org.allbinary.game.health

HealthBarThreedAnimation.jclass <- JR.newClass("HealthBarThreedAnimation", function() HealthBarAnimation.jclass, function() list(),
    list(rectangle = NULL, basicColorFactory = NULL, object3dProcessor = NULL), FALSE)
HealthBarThreedAnimation.jclinitDone <- FALSE
HealthBarThreedAnimation.jclinit <- function() {
    if (!HealthBarThreedAnimation.jclinitDone) {
        HealthBarThreedAnimation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

HealthBarThreedAnimation.jfields <- function(this) {
    invisible(NULL)
    this$basicColorFactory <- BasicColorFactory.jm_getInstance_0()
    this$object3dProcessor <- JR.send(Object3dProcessorUtil.jm_getInstance_0(), "jm_getInstanceObject3dProcessor_0")
    invisible(NULL)
}

HealthBarThreedAnimation.jinit_2 <- function(this, layerInterface, location) {
        HealthBarAnimation.jinit_2(this, layerInterface, location)
        HealthBarThreedAnimation.jfields(this)
        this$basicColor <- JR.get(this$basicColorFactory, "GREEN")
        this$colorP <- JR.send(this$basicColor, "jm_intValue_0")
        this$rectangle <- Rectangle.jnew_5(0, 0, 1, 1, this$basicColor)
        JR.send(this$rectangle, "jm_setDoubleSidedEnabled_1", TRUE)
        JR.send(this$rectangle, "jm_setNormalsEnabled_1", FALSE)
        JR.send(this$rectangle, "jm_setTexturesEnabled_1", FALSE)
    invisible(this)
}
HealthBarThreedAnimation.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(HealthBarThreedAnimation.jclass); HealthBarThreedAnimation.jinit_2(this, jp1, jp2); this }

HealthBarThreedAnimation.jvm_updateColor_0 <- function(this) {
        colorBufferList <- JR.send(JR.send(this$rectangle, "jm_getVertices_0"), "jm_getColor4BufferList_0")
        size <- JR.send(colorBufferList, "jm_size_0")
        {
            index <- size
            while ({ jvalue <- JR.i32(index - 1); index <- jvalue; jvalue } >= 0) {
            JR.send(colorBufferList, "jm_set_2", index, this$basicColor)
            }
        }
}
JR.defineMethod(HealthBarThreedAnimation.jclass, "jm_updateColor_0", HealthBarThreedAnimation.jvm_updateColor_0)

HealthBarThreedAnimation.jvm_updateSize_0 <- function(this) {
        number3dBufferList <- JR.send(JR.send(this$rectangle, "jm_getVertices_0"), "jm_getPointsOnFacesNumber3dBufferList_0")
        width <- this$x2
        height <- JR.imul(this$thickness, 2)
        segsH <- 1
        segsW <- 1
        row <- 0
        col <- 0
        w <- (JR.idiv(width, segsW))
        h <- (JR.idiv(height, segsH))
        width5 <- width / 2
        height5 <- height / 2
        index <- 0
        {
            row <- 0
            while (row <= segsH) {
            {
                col <- 0
                while (col <= segsW) {
                JR.send(number3dBufferList, "jm_set_4", { jvalue <- index; index <- JR.i32(jvalue + 1); jvalue }, col * w - width5, row * h - height5, 0)
                    col <- JR.i32(col + 1)
                }
            }
                row <- JR.i32(row + 1)
            }
        }
}
JR.defineMethod(HealthBarThreedAnimation.jclass, "jm_updateSize_0", HealthBarThreedAnimation.jvm_updateSize_0)

HealthBarThreedAnimation.jvm_onHealthChange_1 <- function(this, newX2) {
        JR.sendSuper(HealthBarThreedAnimation.jclass, this, "jm_onHealthChange_1", newX2)
        JR.send(this, "jm_updateColor_0")
        JR.send(this, "jm_updateSize_0")
}
JR.defineMethod(HealthBarThreedAnimation.jclass, "jm_onHealthChange_1", HealthBarThreedAnimation.jvm_onHealthChange_1)

HealthBarThreedAnimation.jvm_paintThreedXYZ_4 <- function(this, graphics, x, y, z) {
        openGLESGraphics <- graphics
        gl <- JR.send(openGLESGraphics, "jm_getGl10_0")
        viewPosition <- JR.send(this$allbinaryLayer, "jm_getViewPosition_0")
        positionNumber3d <- JR.send(this$rectangle, "jm_getPosition_0")
        JR.set(positionNumber3d, "x", -(JR.send(viewPosition, "jm_getX_0")))
        JR.set(positionNumber3d, "z", -(JR.send(viewPosition, "jm_getY_0")))
        JR.set(positionNumber3d, "y", (JR.i32(JR.send(viewPosition, "jm_getZ_0") + JR.send(this$allbinaryLayer, "jm_getHeight_0"))))
        JR.send(this$object3dProcessor, "jm_drawObject_2", gl, this$rectangle)
}
JR.defineMethod(HealthBarThreedAnimation.jclass, "jm_paintThreedXYZ_4", HealthBarThreedAnimation.jvm_paintThreedXYZ_4)



