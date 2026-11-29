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
# package org.allbinary.game.score

HighScoresHelperBase.jclass <- JR.newClass("HighScoresHelperBase", function() JObject.jclass, function() list(HighScoresHelperBaseInterface.jclass),
    list(logUtil = NULL, highScoresArrayP = NULL), FALSE)
HighScoresHelperBase.jclinitDone <- FALSE
HighScoresHelperBase.jclinit <- function() {
    if (!HighScoresHelperBase.jclinitDone) {
        HighScoresHelperBase.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

HighScoresHelperBase.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$highScoresArrayP <- JR.get(LastFetchHighScoresFactory.jm_getInstance_0(), "highScoresArray")
    invisible(NULL)
}
HighScoresHelperBase.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    HighScoresHelperBase.jfields(this)
    invisible(this)
}
HighScoresHelperBase.jnew_0 <- function() { this <- JR.newObject(HighScoresHelperBase.jclass); HighScoresHelperBase.jinit_0(this); this }

HighScoresHelperBase.jvm_setHighScoresArray_1 <- function(this, highScoresArrayP) {
        if (!is.null(highScoresArrayP)) {
            commonStrings <- CommonStrings.jm_getInstance_0()
            JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.get(commonStrings, "START")), "jm_appendint_1", JR.alength(highScoresArrayP))), this, "setHighScoresArray")
        } else {
            commonStrings <- CommonStrings.jm_getInstance_0()
            JR.send(this$logUtil, "jm_putF_3", JR.get(commonStrings, "START"), this, "setHighScoresArray")
        }
        this$highScoresArrayP <- highScoresArrayP
}
JR.defineMethod(HighScoresHelperBase.jclass, "jm_setHighScoresArray_1", HighScoresHelperBase.jvm_setHighScoresArray_1)

HighScoresHelperBase.jvm_getNextHighScores_0 <- function(this) {
        return(NullHighScoresSingletonFactory.jm_getInstance_0())
}
JR.defineMethod(HighScoresHelperBase.jclass, "jm_getNextHighScores_0", HighScoresHelperBase.jvm_getNextHighScores_0)

HighScoresHelperBase.jvm_isAnyHighScores_0 <- function(this) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(HighScoresHelperBase.jclass, "jm_isAnyHighScores_0", HighScoresHelperBase.jvm_isAnyHighScores_0)

HighScoresHelperBase.jvm_setSelectedHighScores_1 <- function(this, selectedHighScores) {
}
JR.defineMethod(HighScoresHelperBase.jclass, "jm_setSelectedHighScores_1", HighScoresHelperBase.jvm_setSelectedHighScores_1)

HighScoresHelperBase.jvm_getSelectedHighScores_0 <- function(this) {
        return(NullHighScoresSingletonFactory.jm_getInstance_0())
}
JR.defineMethod(HighScoresHelperBase.jclass, "jm_getSelectedHighScores_0", HighScoresHelperBase.jvm_getSelectedHighScores_0)

HighScoresHelperBase.jvm_getHighScoresArray_0 <- function(this) {
        return(this$highScoresArrayP)
}
JR.defineMethod(HighScoresHelperBase.jclass, "jm_getHighScoresArray_0", HighScoresHelperBase.jvm_getHighScoresArray_0)

HighScoresHelperBase.jvm_selectHighScores_0 <- function(this) {
}
JR.defineMethod(HighScoresHelperBase.jclass, "jm_selectHighScores_0", HighScoresHelperBase.jvm_selectHighScores_0)



