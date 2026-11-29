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

BasicTouchButtonCellPositionFactory.jclass <- JR.newClass("BasicTouchButtonCellPositionFactory", function() JObject.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL, TOP_RIGHT = NULL, TOP_LEFT = NULL, SECOND_FROM_TOP_LEFT = NULL, SECOND_FROM_TOP_RIGHT = NULL, TOP_SECOND_FROM_LEFT = NULL, TOP_SECOND_FROM_RIGHT = NULL, BOTTOM_RIGHT = NULL, BOTTOM_SECOND_FROM_RIGHT = NULL, SECOND_FROM_BOTTOM_RIGHT = NULL, THIRD_FROM_BOTTOM_RIGHT = NULL, FOURTH_FROM_BOTTOM_RIGHT = NULL, SECOND_FROM_BOTTOM_SECOND_FROM_RIGHT = NULL, SECOND_FROM_BOTTOM_THIRD_FROM_RIGHT = NULL, SECOND_FROM_BOTTOM_FOURTH_FROM_RIGHT = NULL, BOTTOM_THIRD_FROM_RIGHT = NULL, BOTTOM_FOURTH_FROM_RIGHT = NULL, BOTTOM_SECOND_FROM_LEFT = NULL, SECOND_FROM_BOTTOM_LEFT = NULL, THIRD_FROM_BOTTOM_LEFT = NULL, BOTTOM_LEFT = NULL, SECOND_FROM_BOTTOM_SECOND_FROM_LEFT = NULL), FALSE)
BasicTouchButtonCellPositionFactory.jclinitDone <- FALSE
BasicTouchButtonCellPositionFactory.jclinit <- function() {
    if (!BasicTouchButtonCellPositionFactory.jclinitDone) {
        BasicTouchButtonCellPositionFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BasicTouchButtonCellPositionFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

BasicTouchButtonCellPositionFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    BasicTouchButtonCellPositionFactory.jfields(this)
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
        touchButtonLocationHelper <- TouchButtonLocationHelper.jnew_0()
        cellPositionFactory <- CellPositionFactory.jm_getInstance_0()
        JR.send(cellPositionFactory, "jm_init_2", JR.send(touchButtonLocationHelper, "jm_getTotalColumns_0"), JR.send(touchButtonLocationHelper, "jm_getTotalRows_0"))
        this$TOP_LEFT <- JR.send(cellPositionFactory, "jm_getInstanceColRow_2", 0, 0)
        this$TOP_RIGHT <- JR.send(cellPositionFactory, "jm_getInstanceColRow_2", JR.i32(JR.send(touchButtonLocationHelper, "jm_getTotalColumns_0") - 1), 0)
        this$BOTTOM_LEFT <- JR.send(cellPositionFactory, "jm_getInstanceColRow_2", 0, JR.i32(JR.send(touchButtonLocationHelper, "jm_getTotalRows_0") - 1))
        this$BOTTOM_RIGHT <- JR.send(cellPositionFactory, "jm_getInstanceColRow_2", JR.i32(JR.send(touchButtonLocationHelper, "jm_getTotalColumns_0") - 1), JR.i32(JR.send(touchButtonLocationHelper, "jm_getTotalRows_0") - 1))
        this$BOTTOM_SECOND_FROM_RIGHT <- JR.send(cellPositionFactory, "jm_getInstanceColRow_2", JR.i32(JR.send(touchButtonLocationHelper, "jm_getTotalColumns_0") - 2), JR.i32(JR.send(touchButtonLocationHelper, "jm_getTotalRows_0") - 1))
        this$SECOND_FROM_BOTTOM_RIGHT <- JR.send(cellPositionFactory, "jm_getInstanceColRow_2", JR.i32(JR.send(touchButtonLocationHelper, "jm_getTotalColumns_0") - 1), JR.i32(JR.send(touchButtonLocationHelper, "jm_getTotalRows_0") - 2))
        this$SECOND_FROM_BOTTOM_SECOND_FROM_RIGHT <- JR.send(cellPositionFactory, "jm_getInstanceColRow_2", JR.i32(JR.send(touchButtonLocationHelper, "jm_getTotalColumns_0") - 2), JR.i32(JR.send(touchButtonLocationHelper, "jm_getTotalRows_0") - 2))
        this$BOTTOM_SECOND_FROM_LEFT <- JR.send(cellPositionFactory, "jm_getInstanceColRow_2", 1, JR.i32(JR.send(touchButtonLocationHelper, "jm_getTotalRows_0") - 1))
        this$SECOND_FROM_BOTTOM_LEFT <- JR.send(cellPositionFactory, "jm_getInstanceColRow_2", 0, JR.i32(JR.send(touchButtonLocationHelper, "jm_getTotalRows_0") - 2))
        this$SECOND_FROM_BOTTOM_SECOND_FROM_LEFT <- JR.send(cellPositionFactory, "jm_getInstanceColRow_2", 1, JR.i32(JR.send(touchButtonLocationHelper, "jm_getTotalRows_0") - 2))
        if (JR.send(touchButtonLocationHelper, "jm_getTotalRows_0") > 2) {
            this$SECOND_FROM_TOP_LEFT <- JR.send(cellPositionFactory, "jm_getInstanceColRow_2", 0, 1)
            this$SECOND_FROM_TOP_RIGHT <- JR.send(cellPositionFactory, "jm_getInstanceColRow_2", JR.i32(JR.send(touchButtonLocationHelper, "jm_getTotalColumns_0") - 1), 1)
        } else {
            this$SECOND_FROM_TOP_LEFT <- JR.get(cellPositionFactory, "NONE")
            this$SECOND_FROM_TOP_RIGHT <- JR.get(cellPositionFactory, "NONE")
        }
        if (JR.send(touchButtonLocationHelper, "jm_getTotalRows_0") >= 4) {
            this$THIRD_FROM_BOTTOM_RIGHT <- JR.send(cellPositionFactory, "jm_getInstanceColRow_2", JR.i32(JR.send(touchButtonLocationHelper, "jm_getTotalColumns_0") - 1), JR.i32(JR.send(touchButtonLocationHelper, "jm_getTotalRows_0") - 3))
            this$FOURTH_FROM_BOTTOM_RIGHT <- JR.send(cellPositionFactory, "jm_getInstanceColRow_2", JR.i32(JR.send(touchButtonLocationHelper, "jm_getTotalColumns_0") - 1), JR.i32(JR.send(touchButtonLocationHelper, "jm_getTotalRows_0") - 4))
            this$THIRD_FROM_BOTTOM_LEFT <- JR.send(cellPositionFactory, "jm_getInstanceColRow_2", 0, JR.i32(JR.send(touchButtonLocationHelper, "jm_getTotalRows_0") - 3))
        } else {
            this$THIRD_FROM_BOTTOM_RIGHT <- JR.get(cellPositionFactory, "NONE")
            this$FOURTH_FROM_BOTTOM_RIGHT <- JR.get(cellPositionFactory, "NONE")
            this$THIRD_FROM_BOTTOM_LEFT <- JR.get(cellPositionFactory, "NONE")
        }
        if (JR.send(touchButtonLocationHelper, "jm_getTotalColumns_0") >= 4) {
            this$SECOND_FROM_BOTTOM_THIRD_FROM_RIGHT <- JR.send(cellPositionFactory, "jm_getInstanceColRow_2", JR.i32(JR.send(touchButtonLocationHelper, "jm_getTotalColumns_0") - 3), JR.i32(JR.send(touchButtonLocationHelper, "jm_getTotalRows_0") - 2))
            this$SECOND_FROM_BOTTOM_FOURTH_FROM_RIGHT <- JR.send(cellPositionFactory, "jm_getInstanceColRow_2", JR.i32(JR.send(touchButtonLocationHelper, "jm_getTotalColumns_0") - 4), JR.i32(JR.send(touchButtonLocationHelper, "jm_getTotalRows_0") - 2))
            this$BOTTOM_THIRD_FROM_RIGHT <- JR.send(cellPositionFactory, "jm_getInstanceColRow_2", JR.i32(JR.send(touchButtonLocationHelper, "jm_getTotalColumns_0") - 3), JR.i32(JR.send(touchButtonLocationHelper, "jm_getTotalRows_0") - 1))
            this$BOTTOM_FOURTH_FROM_RIGHT <- JR.send(cellPositionFactory, "jm_getInstanceColRow_2", JR.i32(JR.send(touchButtonLocationHelper, "jm_getTotalColumns_0") - 4), JR.i32(JR.send(touchButtonLocationHelper, "jm_getTotalRows_0") - 1))
            this$TOP_SECOND_FROM_LEFT <- JR.send(cellPositionFactory, "jm_getInstanceColRow_2", 1, 0)
            this$TOP_SECOND_FROM_RIGHT <- JR.send(cellPositionFactory, "jm_getInstanceColRow_2", JR.i32(JR.send(touchButtonLocationHelper, "jm_getTotalColumns_0") - 2), 0)
        } else {
            this$SECOND_FROM_BOTTOM_THIRD_FROM_RIGHT <- JR.get(cellPositionFactory, "NONE")
            this$SECOND_FROM_BOTTOM_FOURTH_FROM_RIGHT <- JR.get(cellPositionFactory, "NONE")
            this$BOTTOM_THIRD_FROM_RIGHT <- JR.get(cellPositionFactory, "NONE")
            this$BOTTOM_FOURTH_FROM_RIGHT <- JR.get(cellPositionFactory, "NONE")
            this$TOP_SECOND_FROM_LEFT <- JR.get(cellPositionFactory, "NONE")
            this$TOP_SECOND_FROM_RIGHT <- JR.get(cellPositionFactory, "NONE")
        }
    invisible(this)
}
BasicTouchButtonCellPositionFactory.jnew_0 <- function() { this <- JR.newObject(BasicTouchButtonCellPositionFactory.jclass); BasicTouchButtonCellPositionFactory.jinit_0(this); this }



