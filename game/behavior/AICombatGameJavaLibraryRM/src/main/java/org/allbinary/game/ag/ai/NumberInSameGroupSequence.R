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

NumberInSameGroupSequence.jclass <- JR.newClass("NumberInSameGroupSequence", function() JObject.jclass, function() list(),
    list(NUMBER_ON_SAME_TEAM_SEQUENCE_ZERO = NULL, NUMBER_ON_SAME_TEAM_SEQUENCE_ONE = NULL, NUMBER_ON_SAME_TEAM_SEQUENCE_TWO = NULL, NUMBER_ON_SAME_TEAM_SEQUENCE_THREE = NULL, NUMBER_ON_SAME_TEAM_SEQUENCE_FOUR = NULL, NUMBER_ON_SAME_TEAM_SEQUENCE_FIVE = NULL, NUMBER_ON_SAME_TEAM_SEQUENCE_SIX = NULL, NUMBER_ON_SAME_TEAM_SEQUENCE_SEVEN = NULL, NUMBER_ON_SAME_TEAM_SEQUENCE_EIGHT = NULL, NUMBER_ON_SAME_TEAM_SEQUENCE_NINE = NULL, NUMBER_ON_SAME_TEAM_SEQUENCE = NULL), FALSE)
NumberInSameGroupSequence.jclinitDone <- FALSE
NumberInSameGroupSequence.jclinit <- function() {
    if (!NumberInSameGroupSequence.jclinitDone) {
        NumberInSameGroupSequence.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

NumberInSameGroupSequence.jfields <- function(this) {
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

NumberInSameGroupSequence.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    NumberInSameGroupSequence.jfields(this)
        smallIntegerSingletonFactory <- SmallIntegerSingletonFactory.jm_getInstance_0()
        this$NUMBER_ON_SAME_TEAM_SEQUENCE_ZERO <- JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 100)
        this$NUMBER_ON_SAME_TEAM_SEQUENCE_ONE <- JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 101)
        this$NUMBER_ON_SAME_TEAM_SEQUENCE_TWO <- JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 102)
        this$NUMBER_ON_SAME_TEAM_SEQUENCE_THREE <- JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 103)
        this$NUMBER_ON_SAME_TEAM_SEQUENCE_FOUR <- JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 104)
        this$NUMBER_ON_SAME_TEAM_SEQUENCE_FIVE <- JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 105)
        this$NUMBER_ON_SAME_TEAM_SEQUENCE_SIX <- JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 106)
        this$NUMBER_ON_SAME_TEAM_SEQUENCE_SEVEN <- JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 107)
        this$NUMBER_ON_SAME_TEAM_SEQUENCE_EIGHT <- JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 108)
        this$NUMBER_ON_SAME_TEAM_SEQUENCE_NINE <- JR.send(smallIntegerSingletonFactory, "jm_getAt_1", 109)
        this$NUMBER_ON_SAME_TEAM_SEQUENCE <- JR.arrayOf(list(), this$NUMBER_ON_SAME_TEAM_SEQUENCE_ZERO, this$NUMBER_ON_SAME_TEAM_SEQUENCE_ONE, this$NUMBER_ON_SAME_TEAM_SEQUENCE_THREE, this$NUMBER_ON_SAME_TEAM_SEQUENCE_FOUR, this$NUMBER_ON_SAME_TEAM_SEQUENCE_FIVE, this$NUMBER_ON_SAME_TEAM_SEQUENCE_SIX, this$NUMBER_ON_SAME_TEAM_SEQUENCE_SEVEN, this$NUMBER_ON_SAME_TEAM_SEQUENCE_EIGHT, this$NUMBER_ON_SAME_TEAM_SEQUENCE_NINE)
    invisible(this)
}
NumberInSameGroupSequence.jnew_0 <- function() { this <- JR.newObject(NumberInSameGroupSequence.jclass); NumberInSameGroupSequence.jinit_0(this); this }

NumberInSameGroupSequence.jm_getInstance_0 <- function() {
        return(NumberInSameGroupSequence.jnew_0())
}



