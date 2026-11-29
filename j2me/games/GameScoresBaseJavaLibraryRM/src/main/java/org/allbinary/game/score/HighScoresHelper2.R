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
# package org.allbinary.game.score

HighScoresHelper2.jclass <- JR.newClass("HighScoresHelper2", function() HighScoresHelperBase.jclass, function() list(),
    list(circularIndexUtil = NULL, selectedHighScores = NULL), FALSE)
HighScoresHelper2.jclinitDone <- FALSE
HighScoresHelper2.jclinit <- function() {
    if (!HighScoresHelper2.jclinitDone) {
        HighScoresHelper2.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

HighScoresHelper2.jfields <- function(this) {
    this$circularIndexUtil <- CircularIndexUtil.jm_createInstanceAt_2(0, 0)
    this$selectedHighScores <- NullHighScoresSingletonFactory.jm_getInstance_0()
    invisible(NULL)
}
HighScoresHelper2.jinit_0 <- function(this) {
    HighScoresHelperBase.jinit_0(this)
    HighScoresHelper2.jfields(this)
    invisible(this)
}
HighScoresHelper2.jnew_0 <- function() { this <- JR.newObject(HighScoresHelper2.jclass); HighScoresHelper2.jinit_0(this); this }

HighScoresHelper2.jvm_setSelectedHighScores_1 <- function(this, selectedHighScores) {
        this$selectedHighScores <- selectedHighScores
}
JR.defineMethod(HighScoresHelper2.jclass, "jm_setSelectedHighScores_1", HighScoresHelper2.jvm_setSelectedHighScores_1)

HighScoresHelper2.jvm_getSelectedHighScores_0 <- function(this) {
        return(this$selectedHighScores)
}
JR.defineMethod(HighScoresHelper2.jclass, "jm_getSelectedHighScores_0", HighScoresHelper2.jvm_getSelectedHighScores_0)

HighScoresHelper2.jvm_setHighScoresArray_1 <- function(this, highScoresArrayP) {
        JR.sendSuper(HighScoresHelper2.jclass, this, "jm_setHighScoresArray_1", highScoresArrayP)
        JR.send(this$circularIndexUtil, "jm_setSize_1", JR.alength(this$highScoresArrayP))
        JR.send(this, "jm_selectHighScores_0")
}
JR.defineMethod(HighScoresHelper2.jclass, "jm_setHighScoresArray_1", HighScoresHelper2.jvm_setHighScoresArray_1)

HighScoresHelper2.jvm_selectHighScores_0 <- function(this) {
        if (JR.alength(this$highScoresArrayP) == 0) {
            JR.send(this, "jm_setSelectedHighScores_1", NullHighScoresSingletonFactory.jm_getInstance_0())
            return(invisible(NULL))
        }
        JR.send(this$circularIndexUtil, "jm_next_0")
        highScores <- JR.aget(this$highScoresArrayP, JR.send(this$circularIndexUtil, "jm_getIndex_0"))
        index <- 0
        while (JR.send(highScores, "jm_getTotal_0") < 1 && index < JR.alength(this$highScoresArrayP)) {
            highScores <- JR.aget(this$highScoresArrayP, JR.send(this$circularIndexUtil, "jm_next_0"))
            index <- JR.i32(index + 1)
        }
        JR.send(this, "jm_setSelectedHighScores_1", highScores)
}
JR.defineMethod(HighScoresHelper2.jclass, "jm_selectHighScores_0", HighScoresHelper2.jvm_selectHighScores_0)



