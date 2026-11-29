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

ArrayAI.jclass <- JR.newClass("ArrayAI", function() BasicAI.jclass, function() list(),
    list(artificialIntelligenceInterfaceArray = NULL), FALSE)
ArrayAI.jclinitDone <- FALSE
ArrayAI.jclinit <- function() {
    if (!ArrayAI.jclinitDone) {
        ArrayAI.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ArrayAI.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

ArrayAI.jinit_3 <- function(this, artificialIntelligenceInterface, ownerLayerInterface, gameInput) {
        BasicAI.jinit_2(this, ownerLayerInterface, gameInput)
        ArrayAI.jfields(this)
        this$artificialIntelligenceInterfaceArray <- artificialIntelligenceInterface
    invisible(this)
}
ArrayAI.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(ArrayAI.jclass); ArrayAI.jinit_3(this, jp1, jp2, jp3); this }

ArrayAI.jvm_processAI_1 <- function(this, allBinaryLayerManager) {
        size <- JR.alength(this$artificialIntelligenceInterfaceArray)
        {
            index <- 0
            while (index < size) {
            JR.send(JR.aget(this$artificialIntelligenceInterfaceArray, index), "jm_processAI_1", allBinaryLayerManager)
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(ArrayAI.jclass, "jm_processAI_1", ArrayAI.jvm_processAI_1)

ArrayAI.jvm_getArtificialIntelligenceInterface_0 <- function(this) {
        return(this$artificialIntelligenceInterfaceArray)
}
JR.defineMethod(ArrayAI.jclass, "jm_getArtificialIntelligenceInterface_0", ArrayAI.jvm_getArtificialIntelligenceInterface_0)



