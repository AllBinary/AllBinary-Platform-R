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

ScoreableAddOnlyForHud.jclass <- JR.newClass("ScoreableAddOnlyForHud", function() Scoreable.jclass, function() list(),
    list(scoreHudWidget = NULL), FALSE)
ScoreableAddOnlyForHud.jclinitDone <- FALSE
ScoreableAddOnlyForHud.jclinit <- function() {
    if (!ScoreableAddOnlyForHud.jclinitDone) {
        ScoreableAddOnlyForHud.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ScoreableAddOnlyForHud.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

ScoreableAddOnlyForHud.jinit_1 <- function(this, scoreVectorGraphic) {
        Scoreable.jinit_1(this, 0)
        ScoreableAddOnlyForHud.jfields(this)
        this$scoreHudWidget <- scoreVectorGraphic
        JR.send(JR.send(this, "jm_getScoreHudWidget_0"), "jm_set_1", 0)
    invisible(this)
}
ScoreableAddOnlyForHud.jnew_1 <- function(jp1) { this <- JR.newObject(ScoreableAddOnlyForHud.jclass); ScoreableAddOnlyForHud.jinit_1(this, jp1); this }

ScoreableAddOnlyForHud.jvm_removePoints_1 <- function(this, points) {
}
JR.defineMethod(ScoreableAddOnlyForHud.jclass, "jm_removePoints_1", ScoreableAddOnlyForHud.jvm_removePoints_1)

ScoreableAddOnlyForHud.jvm_addPoints_1 <- function(this, points) {
        JR.sendSuper(ScoreableAddOnlyForHud.jclass, this, "jm_addPoints_1", points)
        JR.send(JR.send(this, "jm_getScoreHudWidget_0"), "jm_add_1", points)
}
JR.defineMethod(ScoreableAddOnlyForHud.jclass, "jm_addPoints_1", ScoreableAddOnlyForHud.jvm_addPoints_1)

ScoreableAddOnlyForHud.jvm_getScoreHudWidget_0 <- function(this) {
        return(this$scoreHudWidget)
}
JR.defineMethod(ScoreableAddOnlyForHud.jclass, "jm_getScoreHudWidget_0", ScoreableAddOnlyForHud.jvm_getScoreHudWidget_0)



