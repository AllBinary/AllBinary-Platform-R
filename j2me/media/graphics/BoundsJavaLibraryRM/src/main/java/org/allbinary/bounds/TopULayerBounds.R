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
# package org.allbinary.bounds

TopULayerBounds.jclass <- JR.newClass("TopULayerBounds", function() LayerBounds.jclass, function() list(),
    list(), FALSE)
TopULayerBounds.jclinitDone <- FALSE
TopULayerBounds.jclinit <- function() {
    if (!TopULayerBounds.jclinitDone) {
        TopULayerBounds.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TopULayerBounds.jfields <- function(this) {
    invisible(NULL)
}

TopULayerBounds.jinit_1 <- function(this, rectangle) {
        LayerBounds.jinit_1(this, rectangle)
        TopULayerBounds.jfields(this)
    invisible(this)
}
TopULayerBounds.jnew_1 <- function(jp1) { this <- JR.newObject(TopULayerBounds.jclass); TopULayerBounds.jinit_1(this, jp1); this }

TopULayerBounds.jvm_visit_1 <- function(this, boundsVisitorInterface) {
        if (JR.send(boundsVisitorInterface, "jm_getX_0") > JR.send(this$rectangle, "jm_getMaxX_0")) {
            JR.send(boundsVisitorInterface, "jm_maxX_0")
        }
        if (JR.send(boundsVisitorInterface, "jm_getX_0") < JR.send(JR.send(this$rectangle, "jm_getPoint_0"), "jm_getX_0")) {
            JR.send(boundsVisitorInterface, "jm_minX_0")
        }
        if (JR.send(boundsVisitorInterface, "jm_getY_0") < JR.send(JR.send(this$rectangle, "jm_getPoint_0"), "jm_getY_0")) {
            JR.send(boundsVisitorInterface, "jm_minY_0")
        }
}
JR.defineMethod(TopULayerBounds.jclass, "jm_visit_1", TopULayerBounds.jvm_visit_1)



