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

BasicProbabilityAIDataFactory.jclass <- JR.newClass("BasicProbabilityAIDataFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
BasicProbabilityAIDataFactory.jclinitDone <- FALSE
BasicProbabilityAIDataFactory.jclinit <- function() {
    if (!BasicProbabilityAIDataFactory.jclinitDone) {
        BasicProbabilityAIDataFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BasicProbabilityAIDataFactory.jfields <- function(this) {
    invisible(NULL)
}
BasicProbabilityAIDataFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    BasicProbabilityAIDataFactory.jfields(this)
    invisible(this)
}
BasicProbabilityAIDataFactory.jnew_0 <- function() { this <- JR.newObject(BasicProbabilityAIDataFactory.jclass); BasicProbabilityAIDataFactory.jinit_0(this); this }

BasicProbabilityAIDataFactory.jvm_getInstance_0 <- function(this) {
        likelyhoodIntegerArray <- JR.newArray(NULL, JR.i32(Canvas.jstatic_KEY_NUM9() + 1), 2)
        smallIntegerSingletonFactory <- SmallIntegerSingletonFactory.jm_getInstance_0()
        JR.aset(JR.aget(likelyhoodIntegerArray, Canvas.jstatic_UP()), 0, JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 0))
        JR.aset(JR.aget(likelyhoodIntegerArray, Canvas.jstatic_UP()), 1, JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 10))
        JR.aset(JR.aget(likelyhoodIntegerArray, Canvas.jstatic_DOWN()), 0, JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 10))
        JR.aset(JR.aget(likelyhoodIntegerArray, Canvas.jstatic_DOWN()), 1, JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 14))
        JR.aset(JR.aget(likelyhoodIntegerArray, Canvas.jstatic_LEFT()), 0, JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 14))
        JR.aset(JR.aget(likelyhoodIntegerArray, Canvas.jstatic_LEFT()), 1, JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 18))
        JR.aset(JR.aget(likelyhoodIntegerArray, Canvas.jstatic_RIGHT()), 0, JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 18))
        JR.aset(JR.aget(likelyhoodIntegerArray, Canvas.jstatic_RIGHT()), 1, JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 22))
        JR.aset(JR.aget(likelyhoodIntegerArray, Canvas.jstatic_KEY_NUM7()), 0, JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 22))
        JR.aset(JR.aget(likelyhoodIntegerArray, Canvas.jstatic_KEY_NUM7()), 1, JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 26))
        JR.aset(JR.aget(likelyhoodIntegerArray, Canvas.jstatic_KEY_NUM9()), 0, JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 26))
        JR.aset(JR.aget(likelyhoodIntegerArray, Canvas.jstatic_KEY_NUM9()), 1, JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 30))
        JR.aset(JR.aget(likelyhoodIntegerArray, Canvas.jstatic_KEY_NUM1()), 0, JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 30))
        JR.aset(JR.aget(likelyhoodIntegerArray, Canvas.jstatic_KEY_NUM1()), 1, JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 40))
        repeatLikelyhoodIntegerArray <- JR.newArray(NULL, JR.i32(Canvas.jstatic_KEY_NUM9() + 1))
        JR.aset(repeatLikelyhoodIntegerArray, Canvas.jstatic_UP(), JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 0))
        JR.aset(repeatLikelyhoodIntegerArray, Canvas.jstatic_DOWN(), JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 0))
        JR.aset(repeatLikelyhoodIntegerArray, Canvas.jstatic_LEFT(), JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 0))
        JR.aset(repeatLikelyhoodIntegerArray, Canvas.jstatic_RIGHT(), JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 0))
        JR.aset(repeatLikelyhoodIntegerArray, Canvas.jstatic_KEY_NUM7(), JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 0))
        JR.aset(repeatLikelyhoodIntegerArray, Canvas.jstatic_KEY_NUM9(), JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 0))
        JR.aset(repeatLikelyhoodIntegerArray, Canvas.jstatic_KEY_NUM1(), JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 10))
        inputProbability <- InputProbability.jnew_4(likelyhoodIntegerArray, repeatLikelyhoodIntegerArray, 42, NoTimeDelayHelper.jstatic_SINGLETON())
        return(JR.send(inputProbability, "jm_toHashtable_0"))
}
JR.defineMethod(BasicProbabilityAIDataFactory.jclass, "jm_getInstance_0", BasicProbabilityAIDataFactory.jvm_getInstance_0)



