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
# package org.allbinary.game.ag.ai

InputProbability.jclass <- JR.newClass("InputProbability", function() JObject.jclass, function() list(),
    list(likelyhoodIntegerArray = NULL, repeatLikelyhoodIntegerArray = NULL, max = 0, timeDelayHelper = NULL), FALSE)
InputProbability.jcell_INPUT_PROBABILITY <- NULL
InputProbability.jclinitDone <- FALSE
InputProbability.jclinit <- function() {
    if (!InputProbability.jclinitDone) {
        InputProbability.jclinitDone <<- TRUE
        InputProbability.jcell_INPUT_PROBABILITY <<- JR.send(SmallIntegerSingletonFactory.jm_getInstance_0(), "jm_getAt_1", 0)
    }
    invisible(NULL)
}
InputProbability.jstatic_INPUT_PROBABILITY <- function() { InputProbability.jclinit(); InputProbability.jcell_INPUT_PROBABILITY }
InputProbability.jsetstatic_INPUT_PROBABILITY <- function(jvalue) { InputProbability.jclinit(); InputProbability.jcell_INPUT_PROBABILITY <<- jvalue; invisible(jvalue) }

InputProbability.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

InputProbability.jinit_4 <- function(this, likelyhoodIntegerArray, repeatLikelyhoodIntegerArray, max, timeDelayHelper) {
    JObject.jinit_0(this)
    InputProbability.jfields(this)
        this$likelyhoodIntegerArray <- likelyhoodIntegerArray
        this$repeatLikelyhoodIntegerArray <- repeatLikelyhoodIntegerArray
        this$max <- max
        this$timeDelayHelper <- timeDelayHelper
    invisible(this)
}
InputProbability.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(InputProbability.jclass); InputProbability.jinit_4(this, jp1, jp2, jp3, jp4); this }

InputProbability.jvm_getLikelyhoodIntegerArray_0 <- function(this) {
        return(this$likelyhoodIntegerArray)
}
JR.defineMethod(InputProbability.jclass, "jm_getLikelyhoodIntegerArray_0", InputProbability.jvm_getLikelyhoodIntegerArray_0)

InputProbability.jvm_getRepeatLikelyhoodIntegerArray_0 <- function(this) {
        return(this$repeatLikelyhoodIntegerArray)
}
JR.defineMethod(InputProbability.jclass, "jm_getRepeatLikelyhoodIntegerArray_0", InputProbability.jvm_getRepeatLikelyhoodIntegerArray_0)

InputProbability.jvm_getMax_0 <- function(this) {
        return(this$max)
}
JR.defineMethod(InputProbability.jclass, "jm_getMax_0", InputProbability.jvm_getMax_0)

InputProbability.jvm_getTimeDelayHelper_0 <- function(this) {
        return(this$timeDelayHelper)
}
JR.defineMethod(InputProbability.jclass, "jm_getTimeDelayHelper_0", InputProbability.jvm_getTimeDelayHelper_0)

InputProbability.jvm_toHashtable_0 <- function(this) {
        hashtable <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashtable_0")
        JR.send(hashtable, "jm_put_2", InputProbability.jstatic_INPUT_PROBABILITY(), this)
        return(hashtable)
}
JR.defineMethod(InputProbability.jclass, "jm_toHashtable_0", InputProbability.jvm_toHashtable_0)



