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

LapWidget.jclass <- JR.newClass("LapWidget", function() BasicHud.jclass, function() list(),
    list(LAP_STR = NULL, OF_STR = NULL, string = NULL), FALSE)
LapWidget.jclinitDone <- FALSE
LapWidget.jclinit <- function() {
    if (!LapWidget.jclinitDone) {
        LapWidget.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

LapWidget.jfields <- function(this) {
    this$LAP_STR <- "Lap "
    this$OF_STR <- " of "
    this$string <- JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")
    invisible(NULL)
}

LapWidget.jinit_3 <- function(this, location, direction, basicColor) {
        BasicHud.jinit_4(this, location, direction, 2, basicColor)
        LapWidget.jfields(this)
        this$updateMaxHeight <- 15
        this$updateMaxWidth <- 40
    invisible(this)
}
LapWidget.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(LapWidget.jclass); LapWidget.jinit_3(this, jp1, jp2, jp3); this }

LapWidget.jvm_update_1 <- function(this, lapInfo) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_delete_2", 0, JR.send(stringBuffer, "jm_length_0"))
        JR.send(stringBuffer, "jm_append_1", this$LAP_STR)
        JR.send(stringBuffer, "jm_appendint_1", JR.send(lapInfo, "jm_getCurrentLap_0"))
        JR.send(stringBuffer, "jm_append_1", this$OF_STR)
        JR.send(stringBuffer, "jm_appendint_1", JR.send(lapInfo, "jm_getTotalLaps_0"))
        this$string <- JR.toString(stringBuffer)
}
JR.defineMethod(LapWidget.jclass, "jm_update_1", LapWidget.jvm_update_1)

LapWidget.jvm_paint_1 <- function(this, graphics) {
        JR.sendSuper(LapWidget.jclass, this, "jm_paintString_2", graphics, this$string)
}
JR.defineMethod(LapWidget.jclass, "jm_paint_1", LapWidget.jvm_paint_1)



