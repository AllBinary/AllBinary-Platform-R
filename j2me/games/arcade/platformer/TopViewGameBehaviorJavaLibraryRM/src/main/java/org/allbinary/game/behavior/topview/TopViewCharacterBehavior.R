# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.game.behavior.topview

TopViewCharacterBehavior.jclass <- JR.newClass("TopViewCharacterBehavior", function() JObject.jclass, function() list(),
    list(), FALSE)
TopViewCharacterBehavior.jclinitDone <- FALSE
TopViewCharacterBehavior.jclinit <- function() {
    if (!TopViewCharacterBehavior.jclinitDone) {
        TopViewCharacterBehavior.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TopViewCharacterBehavior.jfields <- function(this) {
    invisible(NULL)
}
TopViewCharacterBehavior.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    TopViewCharacterBehavior.jfields(this)
    invisible(this)
}
TopViewCharacterBehavior.jnew_0 <- function() { this <- JR.newObject(TopViewCharacterBehavior.jclass); TopViewCharacterBehavior.jinit_0(this); this }

TopViewCharacterBehavior.jvm_terrainEvent_6 <- function(this, layer, direction, x, y, geographicMapInterfaceArray, geographicMapCellPosition) {
}
JR.defineMethod(TopViewCharacterBehavior.jclass, "jm_terrainEvent_6", TopViewCharacterBehavior.jvm_terrainEvent_6)

TopViewCharacterBehavior.jvm_terrainMove_4 <- function(this, layer, geographicMapInterfaceArray, x, y) {
}
JR.defineMethod(TopViewCharacterBehavior.jclass, "jm_terrainMove_4", TopViewCharacterBehavior.jvm_terrainMove_4)

TopViewCharacterBehavior.jvm_hasSolidBlock_2 <- function(this, geographicMapInterfaceArray, geographicMapCellTypeArray) {
        size <- JR.alength(geographicMapInterfaceArray)
        basicTopViewGeographicMapCellTypeFactory <- NULL
        {
            index <- 0
            while (index < size) {
            basicTopViewGeographicMapCellTypeFactory <- JR.send(JR.aget(geographicMapInterfaceArray, index), "jm_getGeographicMapCellTypeFactory_0")
            if (JR.send(JR.get(basicTopViewGeographicMapCellTypeFactory, "BLOCK_CELL_TYPE"), "jm_isType_1", JR.aget(geographicMapCellTypeArray, index))) {
                return(TRUE)
            }
                index <- JR.i32(index + 1)
            }
        }
        return(FALSE)
}
JR.defineMethod(TopViewCharacterBehavior.jclass, "jm_hasSolidBlock_2", TopViewCharacterBehavior.jvm_hasSolidBlock_2)



