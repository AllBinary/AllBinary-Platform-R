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
# package org.allbinary.media.graphics.geography.map

GeographicMapInterface.jclass <- JR.newClass("GeographicMapInterface", function() NULL, function() list(),
    list(), TRUE)
GeographicMapInterface.jclinitDone <- FALSE
GeographicMapInterface.jclinit <- function() {
    if (!GeographicMapInterface.jclinitDone) {
        GeographicMapInterface.jclinitDone <<- TRUE
    }
    invisible(NULL)
}
JR.declareMethod(GeographicMapInterface.jclass, "jm_getId_0")
JR.declareMethod(GeographicMapInterface.jclass, "jm_getName_0")
JR.declareMethod(GeographicMapInterface.jclass, "jm_reset_0")
JR.declareMethod(GeographicMapInterface.jclass, "jm_getAllBinaryTiledLayer_0")
JR.declareMethod(GeographicMapInterface.jclass, "jm_getCellPositionsAt_3")
JR.declareMethod(GeographicMapInterface.jclass, "jm_getCellPositionAtXY_2")
JR.declareMethod(GeographicMapInterface.jclass, "jm_getCellPositionAtXYNoThrow_2")
JR.declareMethod(GeographicMapInterface.jclass, "jm_getCellTypeFromMapCellTypeInt_1")
JR.declareMethod(GeographicMapInterface.jclass, "jm_getCellTypeAtXY_2")
JR.declareMethod(GeographicMapInterface.jclass, "jm_getCellTypeAt_1")
JR.declareMethod(GeographicMapInterface.jclass, "jm_getGeographicMapCellPositionFactory_0")
JR.declareMethod(GeographicMapInterface.jclass, "jm_getGeographicMapCellPositionFactoryInterface_0")
JR.declareMethod(GeographicMapInterface.jclass, "jm_getForegroundBasicColor_0")
JR.declareMethod(GeographicMapInterface.jclass, "jm_getBackgroundBasicColor_0")



