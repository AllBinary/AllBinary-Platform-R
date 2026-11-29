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
# package org.allbinary.game.ag.layer.hud.basic.score

ScoreHudWidget.jclass <- JR.newClass("ScoreHudWidget", function() NumberStringHud.jclass, function() list(),
    list(), FALSE)
ScoreHudWidget.jclinitDone <- FALSE
ScoreHudWidget.jclinit <- function() {
    if (!ScoreHudWidget.jclinitDone) {
        ScoreHudWidget.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ScoreHudWidget.jfields <- function(this) {
    invisible(NULL)
}

ScoreHudWidget.jinit_5 <- function(this, maxscore, location, direction, bufferZone, basicColor) {
        NumberStringHud.jinit_6(this, "Pts ", maxscore, location, direction, bufferZone, basicColor)
        ScoreHudWidget.jfields(this)
        this$updateMaxHeight <- 14
    invisible(this)
}
ScoreHudWidget.jnew_5 <- function(jp1, jp2, jp3, jp4, jp5) { this <- JR.newObject(ScoreHudWidget.jclass); ScoreHudWidget.jinit_5(this, jp1, jp2, jp3, jp4, jp5); this }

ScoreHudWidget.jm_getInstance_3 <- function(maxscore, location, direction) {
        return(ScoreHudWidget.jnew_5(maxscore, location, direction, 2, JR.get(BasicColorFactory.jm_getInstance_0(), "GREY")))
}

ScoreHudWidget.jvm_updateMeasurement_1 <- function(this, graphics) {
        font <- JR.send(graphics, "jm_getFont_0")
        this$updateMaxWidth <- JR.imul(JR.send(font, "jm_getSize_0"), 5)
        JR.sendSuper(ScoreHudWidget.jclass, this, "jm_updateMeasurement_1", graphics)
}
JR.defineMethod(ScoreHudWidget.jclass, "jm_updateMeasurement_1", ScoreHudWidget.jvm_updateMeasurement_1)



