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
# package org.allbinary.game.ag.ai

BoundBounceAI.jclass <- JR.newClass("BoundBounceAI", function() BasicAI.jclass, function() list(),
    list(currentRelativeAngle = 0, layerBounds = NULL, boundsVisitorInterface = NULL), FALSE)
BoundBounceAI.jclinitDone <- FALSE
BoundBounceAI.jclinit <- function() {
    if (!BoundBounceAI.jclinitDone) {
        BoundBounceAI.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BoundBounceAI.jfields <- function(this) {
    this$currentRelativeAngle <- 0
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

BoundBounceAI.jinit_4 <- function(this, ownerLayerInterface, gameInput, layerBounds, boundsVisitorInterface) {
        BasicAI.jinit_2(this, ownerLayerInterface, gameInput)
        BoundBounceAI.jfields(this)
        this$layerBounds <- layerBounds
        this$boundsVisitorInterface <- boundsVisitorInterface
    invisible(this)
}
BoundBounceAI.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(BoundBounceAI.jclass); BoundBounceAI.jinit_4(this, jp1, jp2, jp3, jp4); this }

BoundBounceAI.jvm_paint_1 <- function(this, graphics) {
        rectange <- JR.send(this$layerBounds, "jm_getRectangleP_0")
        JR.send(graphics, "jm_drawRect_4", JR.send(JR.send(rectange, "jm_getPoint_0"), "jm_getX_0"), JR.send(JR.send(rectange, "jm_getPoint_0"), "jm_getY_0"), JR.send(rectange, "jm_getWidth_0"), JR.send(rectange, "jm_getHeight_0"))
}
JR.defineMethod(BoundBounceAI.jclass, "jm_paint_1", BoundBounceAI.jvm_paint_1)

BoundBounceAI.jvm_processAI_1 <- function(this, allBinaryLayerManager) {
        JR.send(this$layerBounds, "jm_visit_1", this$boundsVisitorInterface)
}
JR.defineMethod(BoundBounceAI.jclass, "jm_processAI_1", BoundBounceAI.jvm_processAI_1)



