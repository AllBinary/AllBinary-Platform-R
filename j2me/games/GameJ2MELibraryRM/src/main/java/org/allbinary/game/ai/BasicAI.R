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
# package org.allbinary.game.ai

BasicAI.jclass <- JR.newClass("BasicAI", function() ArtificialIntelligence.jclass, function() list(GameKeyEventSourceInterface.jclass),
    list(logUtil = NULL, commonStrings = NULL, gameKeyEventFactory = NULL, ownerLayerInterface = NULL, gameInput = NULL, lastKey = 0), FALSE)
BasicAI.jcell_AI_VISITOR <- NULL
BasicAI.jcell_ID <- NULL
BasicAI.jclinitDone <- FALSE
BasicAI.jclinit <- function() {
    if (!BasicAI.jclinitDone) {
        BasicAI.jclinitDone <<- TRUE
        BasicAI.jcell_AI_VISITOR <<- JR.send(SmallIntegerSingletonFactory.jm_getInstance_0(), "jm_getAt_1", 2)
        BasicAI.jcell_ID <<- JR.send(SmallIntegerSingletonFactory.jm_getInstance_0(), "jm_getAt_1", 1)
    }
    invisible(NULL)
}
BasicAI.jstatic_AI_VISITOR <- function() { BasicAI.jclinit(); BasicAI.jcell_AI_VISITOR }
BasicAI.jsetstatic_AI_VISITOR <- function(jvalue) { BasicAI.jclinit(); BasicAI.jcell_AI_VISITOR <<- jvalue; invisible(jvalue) }
BasicAI.jstatic_ID <- function() { BasicAI.jclinit(); BasicAI.jcell_ID }
BasicAI.jsetstatic_ID <- function(jvalue) { BasicAI.jclinit(); BasicAI.jcell_ID <<- jvalue; invisible(jvalue) }

BasicAI.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$gameKeyEventFactory <- GameKeyEventFactory.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    this$lastKey <- JR.i32(-1)
    invisible(NULL)
}

BasicAI.jinit_2 <- function(this, ownerLayerInterface, gameInput) {
    ArtificialIntelligence.jinit_0(this)
    BasicAI.jfields(this)
        this$ownerLayerInterface <- ownerLayerInterface
        this$gameInput <- gameInput
    invisible(this)
}
BasicAI.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(BasicAI.jclass); BasicAI.jinit_2(this, jp1, jp2); this }

BasicAI.jvm_processAI_1 <- function(this, allBinaryLayerManager) {
        JR.throw(Exception.jnew_1(JR.get(this$commonStrings, "NOT_IMPLEMENTED")))
}
JR.defineMethod(BasicAI.jclass, "jm_processAI_1", BasicAI.jvm_processAI_1)

BasicAI.jvm_processKeyAI_1 <- function(this, key) {
        if (key != JR.i32(-1)) {
            JR.send(this$gameInput, "jm_add_1", JR.send(this$gameKeyEventFactory, "jm_getInstanceForKey_2", this, key))
        }
}
JR.defineMethod(BasicAI.jclass, "jm_processKeyAI_1", BasicAI.jvm_processKeyAI_1)

BasicAI.jvm_setLastKey_1 <- function(this, lastKey) {
        this$lastKey <- lastKey
}
JR.defineMethod(BasicAI.jclass, "jm_setLastKey_1", BasicAI.jvm_setLastKey_1)

BasicAI.jvm_getLastKey_0 <- function(this) {
        return(this$lastKey)
}
JR.defineMethod(BasicAI.jclass, "jm_getLastKey_0", BasicAI.jvm_getLastKey_0)

BasicAI.jvm_getOwnerLayerInterface_0 <- function(this) {
        return(this$ownerLayerInterface)
}
JR.defineMethod(BasicAI.jclass, "jm_getOwnerLayerInterface_0", BasicAI.jvm_getOwnerLayerInterface_0)

BasicAI.jvm_getGameInput_0 <- function(this) {
        return(this$gameInput)
}
JR.defineMethod(BasicAI.jclass, "jm_getGameInput_0", BasicAI.jvm_getGameInput_0)

BasicAI.jvm_getName_0 <- function(this) {
        return(JR.className(this))
}
JR.defineMethod(BasicAI.jclass, "jm_getName_0", BasicAI.jvm_getName_0)

BasicAI.jvm_toString_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "NEW_LINE"))
        JR.send(stringBuffer, "jm_append_1", JR.send(this, "jm_getName_0"))
        JR.send(stringBuffer, "jm_append_1", " LastKey: ")
        JR.send(stringBuffer, "jm_append_1", CanvasUtil.jm_getKeyName_1(JR.send(this, "jm_getLastKey_0")))
        return(JR.toString(stringBuffer))
}
JR.defineMethod(BasicAI.jclass, "jm_toString_0", BasicAI.jvm_toString_0)

BasicAI.jvm_getSourceId_0 <- function(this) {
        return(1)
}
JR.defineMethod(BasicAI.jclass, "jm_getSourceId_0", BasicAI.jvm_getSourceId_0)



