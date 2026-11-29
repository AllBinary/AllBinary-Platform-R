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
# package org.allbinary.game.behavior.topview.placement

AllAnimationsEverywhereTileMapPlacementVisitor.jclass <- JR.newClass("AllAnimationsEverywhereTileMapPlacementVisitor", function() TileMapPlacementVisitor.jclass, function() list(),
    list(), FALSE)
AllAnimationsEverywhereTileMapPlacementVisitor.jclinitDone <- FALSE
AllAnimationsEverywhereTileMapPlacementVisitor.jclinit <- function() {
    if (!AllAnimationsEverywhereTileMapPlacementVisitor.jclinitDone) {
        AllAnimationsEverywhereTileMapPlacementVisitor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AllAnimationsEverywhereTileMapPlacementVisitor.jfields <- function(this) {
    invisible(NULL)
}
AllAnimationsEverywhereTileMapPlacementVisitor.jinit_0 <- function(this) {
    TileMapPlacementVisitor.jinit_0(this)
    AllAnimationsEverywhereTileMapPlacementVisitor.jfields(this)
    invisible(this)
}
AllAnimationsEverywhereTileMapPlacementVisitor.jnew_0 <- function() { this <- JR.newObject(AllAnimationsEverywhereTileMapPlacementVisitor.jclass); AllAnimationsEverywhereTileMapPlacementVisitor.jinit_0(this); this }

AllAnimationsEverywhereTileMapPlacementVisitor.jvm_visit_2 <- function(this, lastMap, mapData) {
        size <- JR.alength(mapData)
        size2 <- JR.i32(JR.alength(JR.aget(mapData, 0)) - 7)
        {
            index <- 0
            while (index < size) {
            {
                index2 <- 0
                while (index2 < size2) {
                JR.aset(JR.aget(mapData, index), index2, 1)
                JR.aset(JR.aget(mapData, index), JR.i32(index2 + 1), 17)
                JR.aset(JR.aget(mapData, index), JR.i32(index2 + 2), 33)
                JR.aset(JR.aget(mapData, index), JR.i32(index2 + 3), 49)
                JR.aset(JR.aget(mapData, index), JR.i32(index2 + 4), 65)
                JR.aset(JR.aget(mapData, index), JR.i32(index2 + 5), 81)
                JR.aset(JR.aget(mapData, index), JR.i32(index2 + 6), 97)
                    index2 <- JR.i32(index2 + (7))
                }
            }
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(AllAnimationsEverywhereTileMapPlacementVisitor.jclass, "jm_visit_2", AllAnimationsEverywhereTileMapPlacementVisitor.jvm_visit_2)



