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

BaseDropCellPositionGenerator.jclass <- JR.newClass("BaseDropCellPositionGenerator", function() JObject.jclass, function() list(DropCellPositionGeneratorInterface.jclass),
    list(), FALSE)
BaseDropCellPositionGenerator.jclinitDone <- FALSE
BaseDropCellPositionGenerator.jclinit <- function() {
    if (!BaseDropCellPositionGenerator.jclinitDone) {
        BaseDropCellPositionGenerator.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BaseDropCellPositionGenerator.jfields <- function(this) {
    invisible(NULL)
}
BaseDropCellPositionGenerator.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    BaseDropCellPositionGenerator.jfields(this)
    invisible(this)
}
BaseDropCellPositionGenerator.jnew_0 <- function() { this <- JR.newObject(BaseDropCellPositionGenerator.jclass); BaseDropCellPositionGenerator.jinit_0(this); this }

BaseDropCellPositionGenerator.jvm_getName_0 <- function(this) {
        return(JR.className(this))
}
JR.defineMethod(BaseDropCellPositionGenerator.jclass, "jm_getName_0", BaseDropCellPositionGenerator.jvm_getName_0)

BaseDropCellPositionGenerator.jvm_update_2 <- function(this, allBinaryGameLayerManager, geographicMapInterface) {
}
JR.defineMethod(BaseDropCellPositionGenerator.jclass, "jm_update_2", BaseDropCellPositionGenerator.jvm_update_2)

BaseDropCellPositionGenerator.jvm_isDropAllowedAt_1 <- function(this, geographicMapCellPosition) {
        return(TRUE)
}
JR.defineMethod(BaseDropCellPositionGenerator.jclass, "jm_isDropAllowedAt_1", BaseDropCellPositionGenerator.jvm_isDropAllowedAt_1)

BaseDropCellPositionGenerator.jvm_processTick_1 <- function(this, allBinaryLayerManager) {
}
JR.defineMethod(BaseDropCellPositionGenerator.jclass, "jm_processTick_1", BaseDropCellPositionGenerator.jvm_processTick_1)



