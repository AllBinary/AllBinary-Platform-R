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
# package org.allbinary.layer

LayerInterface.jclass <- JR.newClass("LayerInterface", function() NULL, function() list(NamedInterface.jclass, PaintableInterface.jclass, GroupInterfaceCompositeInterface.jclass, PositionInterface.jclass),
    list(), TRUE)
LayerInterface.jclinitDone <- FALSE
LayerInterface.jclinit <- function() {
    if (!LayerInterface.jclinitDone) {
        LayerInterface.jclinitDone <<- TRUE
    }
    invisible(NULL)
}
JR.declareMethod(LayerInterface.jclass, "jm_getHeight_0")
JR.declareMethod(LayerInterface.jclass, "jm_getWidth_0")
JR.declareMethod(LayerInterface.jclass, "jm_getHalfHeight_0")
JR.declareMethod(LayerInterface.jclass, "jm_getHalfWidth_0")
JR.declareMethod(LayerInterface.jclass, "jm_getXP_0")
JR.declareMethod(LayerInterface.jclass, "jm_getYP_0")
JR.declareMethod(LayerInterface.jclass, "jm_getZP_0")
JR.declareMethod(LayerInterface.jclass, "jm_getX2_0")
JR.declareMethod(LayerInterface.jclass, "jm_getY2_0")
JR.declareMethod(LayerInterface.jclass, "jm_getZ2_0")
JR.declareMethod(LayerInterface.jclass, "jm_isVisible_0")
JR.declareMethod(LayerInterface.jclass, "jm_moveDXYZ_3")
JR.declareMethod(LayerInterface.jclass, "jm_setVisible_1")
JR.declareMethod(LayerInterface.jclass, "jm_implmentsTickableInterface_0")
JR.declareMethod(LayerInterface.jclass, "jm_implmentsCollidableInterface_0")
JR.declareMethod(LayerInterface.jclass, "jm_implmentsGameInputInterface_0")
JR.declareMethod(LayerInterface.jclass, "jm_implmentsArtificialIntelligenceCompositeInterface_0")
JR.declareMethod(LayerInterface.jclass, "jm_getType_0")



