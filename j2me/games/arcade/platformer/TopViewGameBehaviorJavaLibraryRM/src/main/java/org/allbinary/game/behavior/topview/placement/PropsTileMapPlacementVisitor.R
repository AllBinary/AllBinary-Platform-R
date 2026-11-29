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

PropsTileMapPlacementVisitor.jclass <- JR.newClass("PropsTileMapPlacementVisitor", function() TileMapPlacementVisitor.jclass, function() list(),
    list(logUtil = NULL, randomFactory = NULL), FALSE)
PropsTileMapPlacementVisitor.jclinitDone <- FALSE
PropsTileMapPlacementVisitor.jclinit <- function() {
    if (!PropsTileMapPlacementVisitor.jclinitDone) {
        PropsTileMapPlacementVisitor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PropsTileMapPlacementVisitor.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$randomFactory <- MyRandomFactory.jm_getInstance_0()
    invisible(NULL)
}
PropsTileMapPlacementVisitor.jinit_0 <- function(this) {
    TileMapPlacementVisitor.jinit_0(this)
    PropsTileMapPlacementVisitor.jfields(this)
    invisible(this)
}
PropsTileMapPlacementVisitor.jnew_0 <- function() { this <- JR.newObject(PropsTileMapPlacementVisitor.jclass); PropsTileMapPlacementVisitor.jinit_0(this); this }

PropsTileMapPlacementVisitor.jvm_visit_2 <- function(this, lastMap, mapData) {
        layerIndex <- 0
        tileLayer <- (JR.send(lastMap, "jm_getLayer_1", layerIndex))
        mapArray <- JR.send(tileLayer, "jm_getMapArray_0")
        size <- JR.alength(mapData)
        size2 <- JR.alength(JR.aget(mapData, 0))
        {
            index <- 0
            while (index < size) {
            {
                index2 <- 0
                while (index2 < size2) {
                if (JR.same(JR.aget(JR.aget(mapArray, index), index2), 14)) {
                    invisible(NULL)
                } else {
                    JR.send(this, "jm_visit2_4", mapArray, mapData, index, index2)
                }
                if (JR.irem(index, 7) == 0) {
                    if (JR.same(JR.aget(JR.aget(mapArray, index), index2), 19)) {
                        randomInt <- JR.send(this$randomFactory, "jm_getAbsoluteNextIntAllowZero_1", 3)
                        if (randomInt == 0) {
                            JR.aset(JR.aget(mapData, index), index2, 1)
                        } else if (randomInt == 1) {
                            JR.aset(JR.aget(mapData, index), index2, 81)
                        } else if (randomInt == 2) {
                            JR.aset(JR.aget(mapData, index), index2, 97)
                        }
                    } else if (JR.same(JR.aget(JR.aget(mapArray, index), index2), 17)) {
                        randomInt <- JR.send(this$randomFactory, "jm_getAbsoluteNextIntAllowZero_1", 3)
                        if (randomInt == 0) {
                            JR.aset(JR.aget(mapData, index), index2, 17)
                        } else if (randomInt == 1) {
                            JR.aset(JR.aget(mapData, index), index2, 81)
                        } else if (randomInt == 2) {
                            JR.aset(JR.aget(mapData, index), index2, 97)
                        }
                    }
                }
                if (JR.irem(index2, 7) == 0) {
                    if (JR.same(JR.aget(JR.aget(mapArray, index), index2), 34)) {
                        randomInt <- JR.send(this$randomFactory, "jm_getAbsoluteNextIntAllowZero_1", 4)
                        if (randomInt == 0) {
                            JR.aset(JR.aget(mapData, index), index2, 33)
                        } else if (randomInt == 1) {
                            JR.aset(JR.aget(mapData, index), index2, 65)
                        } else if (randomInt == 2) {
                            JR.aset(JR.aget(mapData, index), index2, 81)
                        } else if (randomInt == 3) {
                            JR.aset(JR.aget(mapData, index), index2, 97)
                        }
                    }
                }
                    index2 <- JR.i32(index2 + 1)
                }
            }
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(PropsTileMapPlacementVisitor.jclass, "jm_visit_2", PropsTileMapPlacementVisitor.jvm_visit_2)

PropsTileMapPlacementVisitor.jvm_visit2_4 <- function(this, mapArray, mapData, index, index2) {
        commonStrings <- CommonStrings.jm_getInstance_0()
        countX <- 0
        countY <- 0
        index3 <- JR.i32(index - 1)
        {
            index4 <- JR.i32(index2 - 1)
            while (index4 > 0) {
            index3 <- JR.i32(index3 - 1)
            if (index3 < 0 || index4 < 0) {
                return(invisible(NULL))
            }
            if (!JR.same(JR.aget(JR.aget(mapArray, index3), index4), 14) || !JR.same(JR.aget(JR.aget(mapData, index3), index4), 0)) {
                if (countX > 10 && countY > 10) {
                    {
                        index5 <- JR.i32(index3 + 1)
                        while (index5 < JR.i32(index - 1)) {
                        {
                            index6 <- JR.i32(index4 + 1)
                            while (index6 < JR.i32(index2 - 1)) {
                            if (!JR.same(JR.aget(JR.aget(mapArray, index5), index6), 14) || !JR.same(JR.aget(JR.aget(mapData, index5), index6), 0)) {
                                return(invisible(NULL))
                            }
                                index6 <- JR.i32(index6 + 1)
                            }
                        }
                            index5 <- JR.i32(index5 + 1)
                        }
                    }
                    x <- JR.i32(index - (JR.idiv(countX, 2)))
                    y <- JR.i32(index2 - (JR.idiv(countY, 2)))
                    if (x >= 0 && y >= 0 && x < JR.alength(mapData) && y < JR.alength(JR.aget(mapData, 0))) {
                        invisible(NULL)
                    }
                }
                return(invisible(NULL))
            }
            countY <- JR.i32(countY + 1)
            countX <- JR.i32(countX + 1)
                index4 <- JR.i32(index4 - 1)
            }
        }
}
JR.defineMethod(PropsTileMapPlacementVisitor.jclass, "jm_visit2_4", PropsTileMapPlacementVisitor.jvm_visit2_4)



