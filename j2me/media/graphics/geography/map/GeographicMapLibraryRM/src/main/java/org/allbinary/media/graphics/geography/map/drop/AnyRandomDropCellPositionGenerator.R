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
# package org.allbinary.media.graphics.geography.map.drop

AnyRandomDropCellPositionGenerator.jclass <- JR.newClass("AnyRandomDropCellPositionGenerator", function() BaseDropCellPositionGenerator.jclass, function() list(),
    list(list = NULL, geographicMapInterface = NULL), FALSE)
AnyRandomDropCellPositionGenerator.jclinitDone <- FALSE
AnyRandomDropCellPositionGenerator.jclinit <- function() {
    if (!AnyRandomDropCellPositionGenerator.jclinitDone) {
        AnyRandomDropCellPositionGenerator.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AnyRandomDropCellPositionGenerator.jfields <- function(this) {
    this$list <- BasicArrayListD.jnew_0()
    this$geographicMapInterface <- JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT")
    invisible(NULL)
}
AnyRandomDropCellPositionGenerator.jinit_0 <- function(this) {
    BaseDropCellPositionGenerator.jinit_0(this)
    AnyRandomDropCellPositionGenerator.jfields(this)
    invisible(this)
}
AnyRandomDropCellPositionGenerator.jnew_0 <- function() { this <- JR.newObject(AnyRandomDropCellPositionGenerator.jclass); AnyRandomDropCellPositionGenerator.jinit_0(this); this }

AnyRandomDropCellPositionGenerator.jvm_update_2 <- function(this, allBinaryGameLayerManager, geographicMapInterface) {
        this$geographicMapInterface <- geographicMapInterface
        basicGeographicMapCellPositionFactory <- JR.send(geographicMapInterface, "jm_getGeographicMapCellPositionFactory_0")
        randomFactory <- MyRandomFactory.jm_getInstance_0()
        tiledLayer <- JR.send(geographicMapInterface, "jm_getAllBinaryTiledLayer_0")
        total <- JR.imul(JR.send(tiledLayer, "jm_getColumns_0"), JR.send(tiledLayer, "jm_getRows_0"))
        randomColumn <- 0
        randomRow <- 0
        geographicMapCellPosition <- NULL
        {
            index <- total
            while ({ jvalue <- JR.i32(index - 1); index <- jvalue; jvalue } >= 0) {
            randomColumn <- JR.send(randomFactory, "jm_getAbsoluteNextInt_1", JR.send(tiledLayer, "jm_getColumns_0"))
            randomRow <- JR.send(randomFactory, "jm_getAbsoluteNextInt_1", JR.send(tiledLayer, "jm_getRows_0"))
            geographicMapCellPosition <- JR.send(basicGeographicMapCellPositionFactory, "jm_getAt_2", randomColumn, randomRow)
            if (JR.send(this, "jm_isDropAllowedAt_1", geographicMapCellPosition)) {
                JR.send(this$list, "jm_add_1", geographicMapCellPosition)
            }
            }
        }
}
JR.defineMethod(AnyRandomDropCellPositionGenerator.jclass, "jm_update_2", AnyRandomDropCellPositionGenerator.jvm_update_2)

AnyRandomDropCellPositionGenerator.jvm_processTick_1 <- function(this, allBinaryLayerManager) {
}
JR.defineMethod(AnyRandomDropCellPositionGenerator.jclass, "jm_processTick_1", AnyRandomDropCellPositionGenerator.jvm_processTick_1)



