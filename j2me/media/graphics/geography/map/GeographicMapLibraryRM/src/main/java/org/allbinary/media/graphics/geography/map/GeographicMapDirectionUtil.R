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

GeographicMapDirectionUtil.jclass <- JR.newClass("GeographicMapDirectionUtil", function() JObject.jclass, function() list(),
    list(MESSAGE = NULL, ERROR = NULL, EQUAL = NULL), FALSE)
GeographicMapDirectionUtil.jcell_instance <- NULL
GeographicMapDirectionUtil.jclinitDone <- FALSE
GeographicMapDirectionUtil.jclinit <- function() {
    if (!GeographicMapDirectionUtil.jclinitDone) {
        GeographicMapDirectionUtil.jclinitDone <<- TRUE
        GeographicMapDirectionUtil.jcell_instance <<- GeographicMapDirectionUtil.jnew_0()
    }
    invisible(NULL)
}
GeographicMapDirectionUtil.jstatic_instance <- function() { GeographicMapDirectionUtil.jclinit(); GeographicMapDirectionUtil.jcell_instance }
GeographicMapDirectionUtil.jsetstatic_instance <- function(jvalue) { GeographicMapDirectionUtil.jclinit(); GeographicMapDirectionUtil.jcell_instance <<- jvalue; invisible(jvalue) }

GeographicMapDirectionUtil.jfields <- function(this) {
    this$MESSAGE <- "Cell Position should have been cached!!!"
    this$ERROR <- "Error: "
    this$EQUAL <- " == "
    invisible(NULL)
}

GeographicMapDirectionUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    GeographicMapDirectionUtil.jfields(this)
    invisible(this)
}
GeographicMapDirectionUtil.jnew_0 <- function() { this <- JR.newObject(GeographicMapDirectionUtil.jclass); GeographicMapDirectionUtil.jinit_0(this); this }

GeographicMapDirectionUtil.jm_getInstance_0 <- function() {
        return(GeographicMapDirectionUtil.jstatic_instance())
}

GeographicMapDirectionUtil.jvm_getDirectionFromCellPositionToAdjacentCellPosition_2 <- function(this, fromGeographicMapCellPosition, toGeographicMapCellPosition) {
        fromColumn <- JR.send(fromGeographicMapCellPosition, "jm_getColumn_0")
        fromRow <- JR.send(fromGeographicMapCellPosition, "jm_getRow_0")
        goColumn <- JR.send(toGeographicMapCellPosition, "jm_getColumn_0")
        goRow <- JR.send(toGeographicMapCellPosition, "jm_getRow_0")
        directionFactory <- DirectionFactory.jm_getInstance_0()
        if (JR.i32(fromColumn - 1) == goColumn) {
            return(JR.get(directionFactory, "LEFT"))
        } else if (JR.i32(fromColumn + 1) == goColumn) {
            return(JR.get(directionFactory, "RIGHT"))
        } else if (JR.i32(fromRow - 1) == goRow) {
            return(JR.get(directionFactory, "UP"))
        } else if (JR.i32(fromRow + 1) == goRow) {
            return(JR.get(directionFactory, "DOWN"))
        } else if (JR.same(fromGeographicMapCellPosition, toGeographicMapCellPosition)) {
            return(JR.get(directionFactory, "NO_DIRECTION"))
        } else if (fromRow == goRow && fromColumn == goColumn) {
            JR.throw(Exception.jnew_1(this$MESSAGE))
        }
        return(JR.get(directionFactory, "NOT_BORDERED_WITH"))
}
JR.defineMethod(GeographicMapDirectionUtil.jclass, "jm_getDirectionFromCellPositionToAdjacentCellPosition_2", GeographicMapDirectionUtil.jvm_getDirectionFromCellPositionToAdjacentCellPosition_2)

GeographicMapDirectionUtil.jvm_getEightDirectionFromCellPositionToAdjacentCellPosition_2 <- function(this, fromGeographicMapCellPosition, toGeographicMapCellPosition) {
        fromColumn <- JR.send(fromGeographicMapCellPosition, "jm_getColumn_0")
        fromRow <- JR.send(fromGeographicMapCellPosition, "jm_getRow_0")
        goColumn <- JR.send(toGeographicMapCellPosition, "jm_getColumn_0")
        goRow <- JR.send(toGeographicMapCellPosition, "jm_getRow_0")
        directionFactory <- DirectionFactory.jm_getInstance_0()
        if (fromRow == goRow) {
            if (JR.i32(fromColumn - 1) == goColumn) {
                return(JR.get(directionFactory, "LEFT"))
            } else if (JR.i32(fromColumn + 1) == goColumn) {
                return(JR.get(directionFactory, "RIGHT"))
            }
        } else if (JR.i32(fromRow - 1) == goRow) {
            if (fromColumn == goColumn) {
                return(JR.get(directionFactory, "UP"))
            }
            if (JR.i32(fromColumn - 1) == goColumn) {
                return(JR.get(directionFactory, "UP_LEFT"))
            } else if (JR.i32(fromColumn + 1) == goColumn) {
                return(JR.get(directionFactory, "UP_RIGHT"))
            }
        } else if (JR.i32(fromRow + 1) == goRow) {
            if (fromColumn == goColumn) {
                return(JR.get(directionFactory, "DOWN"))
            }
            if (JR.i32(fromColumn - 1) == goColumn) {
                return(JR.get(directionFactory, "DOWN_LEFT"))
            } else if (JR.i32(fromColumn + 1) == goColumn) {
                return(JR.get(directionFactory, "DOWN_RIGHT"))
            }
        } else if (JR.same(fromGeographicMapCellPosition, toGeographicMapCellPosition)) {
            return(JR.get(directionFactory, "NO_DIRECTION"))
        } else if (fromRow == goRow && fromColumn == goColumn) {
            JR.throw(Exception.jnew_1(this$MESSAGE))
        }
        return(JR.get(directionFactory, "NOT_BORDERED_WITH"))
}
JR.defineMethod(GeographicMapDirectionUtil.jclass, "jm_getEightDirectionFromCellPositionToAdjacentCellPosition_2", GeographicMapDirectionUtil.jvm_getEightDirectionFromCellPositionToAdjacentCellPosition_2)

GeographicMapDirectionUtil.jvm_getDirectionFromCellPositionToCellPosition_2 <- function(this, fromGeographicMapCellPosition, toGeographicMapCellPosition) {
        fromColumn <- JR.send(fromGeographicMapCellPosition, "jm_getColumn_0")
        fromRow <- JR.send(fromGeographicMapCellPosition, "jm_getRow_0")
        goColumn <- JR.send(toGeographicMapCellPosition, "jm_getColumn_0")
        goRow <- JR.send(toGeographicMapCellPosition, "jm_getRow_0")
        directionFactory <- DirectionFactory.jm_getInstance_0()
        if (fromColumn > goColumn) {
            return(JR.get(directionFactory, "LEFT"))
        } else if (fromColumn < goColumn) {
            return(JR.get(directionFactory, "RIGHT"))
        } else if (fromRow > goRow) {
            return(JR.get(directionFactory, "UP"))
        } else if (fromRow < goRow) {
            return(JR.get(directionFactory, "DOWN"))
        }
        stringMaker <- StringMaker.jnew_0()
        string <- JR.toString(JR.send(JR.send(JR.send(stringMaker, "jm_append_1", CellPosition.jm_toStringCellPosition_1(fromGeographicMapCellPosition)), "jm_append_1", " == "), "jm_append_1", CellPosition.jm_toStringCellPosition_1(toGeographicMapCellPosition)))
        JR.send(stringMaker, "jm_delete_2", 0, JR.send(stringMaker, "jm_length_0"))
        JR.throw(Exception.jnew_1(JR.toString(JR.send(JR.send(stringMaker, "jm_append_1", "Error: "), "jm_append_1", string))))
}
JR.defineMethod(GeographicMapDirectionUtil.jclass, "jm_getDirectionFromCellPositionToCellPosition_2", GeographicMapDirectionUtil.jvm_getDirectionFromCellPositionToCellPosition_2)

GeographicMapDirectionUtil.jvm_getEightDirectionFromCellPositionToCellPosition_2 <- function(this, fromGeographicMapCellPosition, toGeographicMapCellPosition) {
        fromColumn <- JR.send(fromGeographicMapCellPosition, "jm_getColumn_0")
        fromRow <- JR.send(fromGeographicMapCellPosition, "jm_getRow_0")
        goColumn <- JR.send(toGeographicMapCellPosition, "jm_getColumn_0")
        goRow <- JR.send(toGeographicMapCellPosition, "jm_getRow_0")
        directionFactory <- DirectionFactory.jm_getInstance_0()
        if (JR.same(fromGeographicMapCellPosition, toGeographicMapCellPosition)) {
            return(JR.get(directionFactory, "NO_DIRECTION"))
        } else if (fromRow == goRow) {
            if (fromColumn > goColumn) {
                return(JR.get(directionFactory, "LEFT"))
            } else if (fromColumn < goColumn) {
                return(JR.get(directionFactory, "RIGHT"))
            }
        } else if (fromRow > goRow) {
            if (fromColumn > goColumn) {
                return(JR.get(directionFactory, "UP_LEFT"))
            } else if (fromColumn < goColumn) {
                return(JR.get(directionFactory, "UP_RIGHT"))
            } else if (fromColumn == goColumn) {
                return(JR.get(directionFactory, "UP"))
            }
        } else if (fromRow < goRow) {
            if (fromColumn > goColumn) {
                return(JR.get(directionFactory, "DOWN_LEFT"))
            } else if (fromColumn < goColumn) {
                return(JR.get(directionFactory, "DOWN_RIGHT"))
            } else if (fromColumn == goColumn) {
                return(JR.get(directionFactory, "DOWN"))
            }
        }
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", this$ERROR)
        JR.send(stringBuffer, "jm_append_1", CellPosition.jm_toStringCellPosition_1(fromGeographicMapCellPosition))
        JR.send(stringBuffer, "jm_append_1", this$EQUAL)
        JR.send(stringBuffer, "jm_append_1", CellPosition.jm_toStringCellPosition_1(toGeographicMapCellPosition))
        JR.throw(Exception.jnew_1(JR.toString(stringBuffer)))
}
JR.defineMethod(GeographicMapDirectionUtil.jclass, "jm_getEightDirectionFromCellPositionToCellPosition_2", GeographicMapDirectionUtil.jvm_getEightDirectionFromCellPositionToCellPosition_2)



