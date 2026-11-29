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
# package org.allbinary.game.layer

VehicleLayerInterface.jclass <- JR.newClass("VehicleLayerInterface", function() NULL, function() list(LayerInterface.jclass, VehiclePropertiesCompositeInterface.jclass),
    list(), TRUE)
VehicleLayerInterface.jclinitDone <- FALSE
VehicleLayerInterface.jclinit <- function() {
    if (!VehicleLayerInterface.jclinitDone) {
        VehicleLayerInterface.jclinitDone <<- TRUE
    }
    invisible(NULL)
}
JR.declareMethod(VehicleLayerInterface.jclass, "jm_getGameKeyEventList_0")
JR.declareMethod(VehicleLayerInterface.jclass, "jm_getSpeedBasicDecimal_0")
JR.declareMethod(VehicleLayerInterface.jclass, "jm_isReadyForExplosion_0")
JR.declareMethod(VehicleLayerInterface.jclass, "jm_getRotationAnimationInterface_0")
JR.declareMethod(VehicleLayerInterface.jclass, "jm_setRotationAnimationInterface_1")
JR.declareMethod(VehicleLayerInterface.jclass, "jm_isDestroyed_0")
JR.declareMethod(VehicleLayerInterface.jclass, "jm_isFinish_0")
JR.declareMethod(VehicleLayerInterface.jclass, "jm_getFinalPosition_0")
JR.declareMethod(VehicleLayerInterface.jclass, "jm_handleFinish_0")
JR.declareMethod(VehicleLayerInterface.jclass, "jm_getGeographicMapCellPositionTracking_0")
JR.declareMethod(VehicleLayerInterface.jclass, "jm_getGeographicMapCellHistoryArray_0")
JR.declareMethod(VehicleLayerInterface.jclass, "jm_setGeographicMapCellHistoryArray_1")



