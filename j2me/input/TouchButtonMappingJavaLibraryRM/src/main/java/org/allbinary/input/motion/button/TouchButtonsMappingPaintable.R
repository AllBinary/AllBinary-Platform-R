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
# package org.allbinary.input.motion.button

TouchButtonsMappingPaintable.jclass <- JR.newClass("TouchButtonsMappingPaintable", function() Paintable.jclass, function() list(),
    list(logUtil = NULL, foregroundColor = 0, paintableTable = NULL, touchButtonLocationHelper = NULL), FALSE)
TouchButtonsMappingPaintable.jclinitDone <- FALSE
TouchButtonsMappingPaintable.jclinit <- function() {
    if (!TouchButtonsMappingPaintable.jclinitDone) {
        TouchButtonsMappingPaintable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TouchButtonsMappingPaintable.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    this$paintableTable <- JR.newArray(NULL, 0, 0)
    this$touchButtonLocationHelper <- TouchButtonLocationHelper.jnew_0()
    invisible(NULL)
}

TouchButtonsMappingPaintable.jinit_1 <- function(this, basicColor) {
    Paintable.jinit_0(this)
    TouchButtonsMappingPaintable.jfields(this)
        this$foregroundColor <- JR.send(basicColor, "jm_intValue_0")
        JR.send(this, "jm_init_0")
    invisible(this)
}
TouchButtonsMappingPaintable.jnew_1 <- function(jp1) { this <- JR.newObject(TouchButtonsMappingPaintable.jclass); TouchButtonsMappingPaintable.jinit_1(this, jp1); this }

TouchButtonsMappingPaintable.jvm_init_0 <- function(this) {
        jcaught1 <- tryCatch({
            this$paintableTable <- JR.send(this, "jm_createPaintableTable_0")
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            commonStrings <- CommonStrings.jm_getInstance_0()
            JR.send(this$logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, "updateRectangle", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(TouchButtonsMappingPaintable.jclass, "jm_init_0", TouchButtonsMappingPaintable.jvm_init_0)

TouchButtonsMappingPaintable.jvm_createPaintableTable_0 <- function(this) {
        totalColumns <- JR.send(this$touchButtonLocationHelper, "jm_getTotalColumns_0")
        totalRows <- JR.send(this$touchButtonLocationHelper, "jm_getTotalRows_0")
        paintableTable <- JR.newArray(NULL, totalColumns, totalRows)
        cellPositionFactory <- CellPositionFactory.jm_getInstance_0()
        commonButtons <- CommonButtons.jm_getInstance_0()
        {
            index <- JR.i32(totalColumns - 1)
            while (index >= 0) {
            {
                rowIndex <- JR.i32(totalRows - 1)
                while (rowIndex >= 0) {
                JR.aset(JR.aget(this$paintableTable, index), rowIndex, TouchButton.jm_createButton_6(JR.get(BasicTouchInputFactory.jm_getInstance_0(), "NONE"), TouchButtonBlankResource.jm_getInstance_0(), JR.get(commonButtons, "NORMAL_BUTTON"), JR.send(cellPositionFactory, "jm_getInstanceColRow_2", index, rowIndex), JR.send(this$touchButtonLocationHelper, "jm_getColumnsRemainderHalf_0"), JR.send(this$touchButtonLocationHelper, "jm_getRowsRemainderHalf_0")))
                    rowIndex <- JR.i32(rowIndex - 1)
                }
            }
                index <- JR.i32(index - 1)
            }
        }
        return(paintableTable)
}
JR.defineMethod(TouchButtonsMappingPaintable.jclass, "jm_createPaintableTable_0", TouchButtonsMappingPaintable.jvm_createPaintableTable_0)

TouchButtonsMappingPaintable.jvm_paint_1 <- function(this, graphics) {
        totalColumns <- JR.send(this$touchButtonLocationHelper, "jm_getTotalColumns_0")
        totalRows <- JR.send(this$touchButtonLocationHelper, "jm_getTotalRows_0")
        {
            index <- JR.i32(totalColumns - 1)
            while (index >= 0) {
            {
                rowIndex <- JR.i32(totalRows - 1)
                while (rowIndex >= 0) {
                JR.send(JR.aget(JR.aget(this$paintableTable, index), rowIndex), "jm_paint_1", graphics)
                    rowIndex <- JR.i32(rowIndex - 1)
                }
            }
                index <- JR.i32(index - 1)
            }
        }
}
JR.defineMethod(TouchButtonsMappingPaintable.jclass, "jm_paint_1", TouchButtonsMappingPaintable.jvm_paint_1)



