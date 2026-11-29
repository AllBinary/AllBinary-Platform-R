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
# package org.allbinary.game.ag.ai.sequence

SequenceAI.jclass <- JR.newClass("SequenceAI", function() ArrayAI.jclass, function() list(),
    list(index = 0), FALSE)
SequenceAI.jcell_SEQUENCE_AI <- NULL
SequenceAI.jclinitDone <- FALSE
SequenceAI.jclinit <- function() {
    if (!SequenceAI.jclinitDone) {
        SequenceAI.jclinitDone <<- TRUE
        SequenceAI.jcell_SEQUENCE_AI <<- "Sequence AI"
    }
    invisible(NULL)
}
SequenceAI.jstatic_SEQUENCE_AI <- function() { SequenceAI.jclinit(); SequenceAI.jcell_SEQUENCE_AI }
SequenceAI.jsetstatic_SEQUENCE_AI <- function(jvalue) { SequenceAI.jclinit(); SequenceAI.jcell_SEQUENCE_AI <<- jvalue; invisible(jvalue) }

SequenceAI.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

SequenceAI.jinit_3 <- function(this, artificialIntelligenceInterfaceArray, ownerLayerInterface, gameInput) {
        ArrayAI.jinit_3(this, artificialIntelligenceInterfaceArray, ownerLayerInterface, gameInput)
        SequenceAI.jfields(this)
    invisible(this)
}
SequenceAI.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(SequenceAI.jclass); SequenceAI.jinit_3(this, jp1, jp2, jp3); this }

SequenceAI.jvm_processAI_1 <- function(this, allBinaryLayerManager) {
        JR.send(JR.aget(JR.send(this, "jm_getArtificialIntelligenceInterface_0"), this$index), "jm_processAI_1", allBinaryLayerManager)
}
JR.defineMethod(SequenceAI.jclass, "jm_processAI_1", SequenceAI.jvm_processAI_1)

SequenceAI.jvm_next_0 <- function(this) {
        this$index <- JR.i32(this$index + 1)
        artificialIntelligenceInterface <- JR.send(this, "jm_getSelectedArtificialIntelligenceInterface_0")
        if (JR.send(artificialIntelligenceInterface, "jm_getId_0") == ArtificialIntelligence.jstatic_AI_ID()) {
            artificialIntelligenceTransitionInterface <- artificialIntelligenceInterface
            JR.send(artificialIntelligenceTransitionInterface, "jm_transition_0")
        }
}
JR.defineMethod(SequenceAI.jclass, "jm_next_0", SequenceAI.jvm_next_0)

SequenceAI.jvm_getIndex_0 <- function(this) {
        return(this$index)
}
JR.defineMethod(SequenceAI.jclass, "jm_getIndex_0", SequenceAI.jvm_getIndex_0)

SequenceAI.jvm_setIndex_1 <- function(this, index) {
        this$index <- index
}
JR.defineMethod(SequenceAI.jclass, "jm_setIndex_1", SequenceAI.jvm_setIndex_1)

SequenceAI.jvm_getSelectedArtificialIntelligenceInterface_0 <- function(this) {
        return(JR.aget(JR.send(this, "jm_getArtificialIntelligenceInterface_0"), this$index))
}
JR.defineMethod(SequenceAI.jclass, "jm_getSelectedArtificialIntelligenceInterface_0", SequenceAI.jvm_getSelectedArtificialIntelligenceInterface_0)

SequenceAI.jvm_getName_0 <- function(this) {
        return(SequenceAI.jstatic_SEQUENCE_AI())
}
JR.defineMethod(SequenceAI.jclass, "jm_getName_0", SequenceAI.jvm_getName_0)

SequenceAI.jvm_toString_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", JR.sendSuper(SequenceAI.jclass, this, "jm_toString_0"))
        JR.send(stringBuffer, "jm_append_1", " Selected AI: ")
        JR.send(stringBuffer, "jm_append_1", JR.send(StringUtil.jm_getInstance_0(), "jm_toString_1", JR.send(this, "jm_getSelectedArtificialIntelligenceInterface_0")))
        return(JR.toString(stringBuffer))
}
JR.defineMethod(SequenceAI.jclass, "jm_toString_0", SequenceAI.jvm_toString_0)



