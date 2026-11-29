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

NumberOnOwnGroupSequenceAIFactory.jclass <- JR.newClass("NumberOnOwnGroupSequenceAIFactory", function() JObject.jclass, function() list(),
    list(logUtil = NULL), FALSE)
NumberOnOwnGroupSequenceAIFactory.jclinitDone <- FALSE
NumberOnOwnGroupSequenceAIFactory.jclinit <- function() {
    if (!NumberOnOwnGroupSequenceAIFactory.jclinitDone) {
        NumberOnOwnGroupSequenceAIFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

NumberOnOwnGroupSequenceAIFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}
NumberOnOwnGroupSequenceAIFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    NumberOnOwnGroupSequenceAIFactory.jfields(this)
    invisible(this)
}
NumberOnOwnGroupSequenceAIFactory.jnew_0 <- function() { this <- JR.newObject(NumberOnOwnGroupSequenceAIFactory.jclass); NumberOnOwnGroupSequenceAIFactory.jinit_0(this); this }

NumberOnOwnGroupSequenceAIFactory.jvm_getInstance_4 <- function(this, hashtable, artificialIntelligenceInterface, ownerLayerInterface, gameInput) {
        integerArray <- JR.get(NumberInSameGroupSequence.jm_getInstance_0(), "NUMBER_ON_SAME_TEAM_SEQUENCE")
        list <- BasicArrayListD.jnew_0()
        {
            index <- 0
            while (index < JR.alength(integerArray)) {
            integerCanBeNull <- JR.send(hashtable, "jm_get_1", JR.aget(integerArray, index))
            if (is.null(integerCanBeNull)) {
                break
            }
            JR.send(list, "jm_add_1", integerCanBeNull)
                index <- JR.i32(index + 1)
            }
        }
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", "Total AI Properties: ")
        JR.send(stringBuffer, "jm_appendint_1", JR.send(list, "jm_size_0"))
        JR.send(stringBuffer, "jm_append_1", " == Total AI: ")
        JR.send(stringBuffer, "jm_appendint_1", JR.alength(artificialIntelligenceInterface))
        JR.send(stringBuffer, "jm_append_1", " + 1")
        commonStrings <- CommonStrings.jm_getInstance_0()
        JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, JR.get(commonStrings, "GET_INSTANCE"))
        if (JR.i32(JR.alength(artificialIntelligenceInterface) - 1) > JR.send(list, "jm_size_0")) {
            JR.throw(Exception.jnew_1("Not enough AI properties."))
        }
        if (JR.i32(JR.alength(artificialIntelligenceInterface) - 1) < JR.send(list, "jm_size_0")) {
            JR.throw(Exception.jnew_1("Too Many AI properties."))
        }
        numberOnSameTeam <- JR.newArray(NULL, JR.send(list, "jm_size_0"))
        {
            index <- 0
            while (index < JR.alength(numberOnSameTeam)) {
            JR.aset(numberOnSameTeam, index, JR.aget(JR.get(list, "objectArray"), index))
                index <- JR.i32(index + 1)
            }
        }
        return(NumberOnOwnGroupSequenceAI.jnew_4(numberOnSameTeam, artificialIntelligenceInterface, ownerLayerInterface, gameInput))
}
JR.defineMethod(NumberOnOwnGroupSequenceAIFactory.jclass, "jm_getInstance_4", NumberOnOwnGroupSequenceAIFactory.jvm_getInstance_4)



