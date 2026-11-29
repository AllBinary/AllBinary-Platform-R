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
# package org.allbinary.graphics.pipeline

GraphicsPipeline.jclass <- JR.newClass("GraphicsPipeline", function() BasicGraphicsPipeline.jclass, function() list(),
    list(), FALSE)
GraphicsPipeline.jclinitDone <- FALSE
GraphicsPipeline.jclinit <- function() {
    if (!GraphicsPipeline.jclinitDone) {
        GraphicsPipeline.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

GraphicsPipeline.jfields <- function(this) {
    invisible(NULL)
}

GraphicsPipeline.jinit_1 <- function(this, points) {
        BasicGraphicsPipeline.jinit_1(this, points)
        GraphicsPipeline.jfields(this)
    invisible(this)
}
GraphicsPipeline.jnew_1 <- function(jp1) { this <- JR.newObject(GraphicsPipeline.jclass); GraphicsPipeline.jinit_1(this, jp1); this }

GraphicsPipeline.jvm_rotateTheta_1 <- function(this, aTheta) {
        newVector <- BasicArrayListD.jnew_0()
        size <- JR.send(this$pointBasicArrayList, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            secondPoint <- JR.send(this$pointBasicArrayList, "jm_get_1", index)
            secondX <- (JR.send(secondPoint, "jm_getX_0") * Math.jm_cos_1(aTheta)) - (JR.send(secondPoint, "jm_getY_0") * Math.jm_sin_1(aTheta))
            secondY <- (JR.send(secondPoint, "jm_getX_0") * Math.jm_sin_1(aTheta)) + (JR.send(secondPoint, "jm_getY_0") * Math.jm_cos_1(aTheta))
            point <- JR.send(PointFactory.jm_getInstance_0(), "jm_createXY_2", (JR.d2i(secondX)), (JR.d2i(secondY)))
            JR.send(newVector, "jm_add_1", point)
                index <- JR.i32(index + 1)
            }
        }
        this$pointBasicArrayList <- newVector
}
JR.defineMethod(GraphicsPipeline.jclass, "jm_rotateTheta_1", GraphicsPipeline.jvm_rotateTheta_1)



