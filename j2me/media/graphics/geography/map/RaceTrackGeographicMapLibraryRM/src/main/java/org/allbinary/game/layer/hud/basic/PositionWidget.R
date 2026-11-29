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
# package org.allbinary.game.layer.hud.basic

#super.paint(graphics, positionString, currentPostString, offset2, offset);
PositionWidget.jclass <- JR.newClass("PositionWidget", function() BasicHud.jclass, function() list(),
    list(position = 0, positionString = NULL), FALSE)
PositionWidget.jclinitDone <- FALSE
PositionWidget.jclinit <- function() {
    if (!PositionWidget.jclinitDone) {
        PositionWidget.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PositionWidget.jfields <- function(this) {
    invisible(NULL)
    this$positionString <- JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")
    invisible(NULL)
}

PositionWidget.jinit_4 <- function(this, position, location, direction, basicColor) {
        BasicHud.jinit_4(this, location, direction, 2, basicColor)
        PositionWidget.jfields(this)
        this$updateMaxHeight <- 10
        this$updateMaxWidth <- 40
    invisible(this)
}
PositionWidget.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(PositionWidget.jclass); PositionWidget.jinit_4(this, jp1, jp2, jp3, jp4); this }

PositionWidget.jvm_get_0 <- function(this) {
        return(this$position)
}
JR.defineMethod(PositionWidget.jclass, "jm_get_0", PositionWidget.jvm_get_0)

PositionWidget.jvm_set_1 <- function(this, position) {
        this$position <- position
        this$positionString <- PositionWidget.jm_toString_1(JR.send(this, "jm_get_0"))
}
JR.defineMethod(PositionWidget.jclass, "jm_set_1", PositionWidget.jvm_set_1)

PositionWidget.jvm_paint_1 <- function(this, graphics) {
        JR.sendSuper(PositionWidget.jclass, this, "jm_paintString_2", graphics, this$positionString)
}
JR.defineMethod(PositionWidget.jclass, "jm_paint_1", PositionWidget.jvm_paint_1)

PositionWidget.jm_toString_1 <- function(position) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", JR.str(position))
        if (position == 1) {
            JR.send(stringBuffer, "jm_append_1", "st")
        } else if (position == 2) {
            JR.send(stringBuffer, "jm_append_1", "nd")
        } else if (position == 3) {
            JR.send(stringBuffer, "jm_append_1", "rd")
        } else {
            JR.send(stringBuffer, "jm_append_1", "th")
        }
        return(JR.toString(stringBuffer))
}



