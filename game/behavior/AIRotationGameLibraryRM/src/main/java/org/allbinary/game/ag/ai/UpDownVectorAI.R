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

UpDownVectorAI.jclass <- JR.newClass("UpDownVectorAI", function() BasicAI.jclass, function() list(),
    list(velocityInterface = NULL, index = 0), FALSE)
UpDownVectorAI.jclinitDone <- FALSE
UpDownVectorAI.jclinit <- function() {
    if (!UpDownVectorAI.jclinitDone) {
        UpDownVectorAI.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

UpDownVectorAI.jfields <- function(this) {
    invisible(NULL)
    this$index <- 0
    invisible(NULL)
}

UpDownVectorAI.jinit_2 <- function(this, ownerLayerInterface, gameInput) {
        BasicAI.jinit_2(this, ownerLayerInterface, gameInput)
        UpDownVectorAI.jfields(this)
        velocityInterfaceCompositeInterface <- JR.send(this, "jm_getOwnerLayerInterface_0")
        this$velocityInterface <- JR.send(velocityInterfaceCompositeInterface, "jm_getVelocityProperties_0")
        JR.send(JR.send(this$velocityInterface, "jm_getVelocityYBasicDecimalP_0"), "jm_setint_1", 0)
    invisible(this)
}
UpDownVectorAI.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(UpDownVectorAI.jclass); UpDownVectorAI.jinit_2(this, jp1, jp2); this }

UpDownVectorAI.jvm_processAI_1 <- function(this, allBinaryLayerManager) {
        y <- JR.imul(JR.send(JR.send(this, "jm_getOwnerLayerInterface_0"), "jm_getHeight_0"), 270)
        if (this$index < 5) {
            basicDecimal <- JR.send(this$velocityInterface, "jm_getVelocityYBasicDecimalP_0")
            JR.send(basicDecimal, "jm_setint_1", 0)
            JR.send(basicDecimal, "jm_addint_1", y)
            this$index <- JR.i32(this$index + 1)
        } else if (this$index < 10) {
            basicDecimal <- JR.send(this$velocityInterface, "jm_getVelocityYBasicDecimalP_0")
            JR.send(basicDecimal, "jm_setint_1", 0)
            JR.send(basicDecimal, "jm_subtractint_1", y)
            this$index <- JR.i32(this$index + 1)
        } else {
            this$index <- 0
            JR.send(this, "jm_processAI_1", allBinaryLayerManager)
        }
}
JR.defineMethod(UpDownVectorAI.jclass, "jm_processAI_1", UpDownVectorAI.jvm_processAI_1)



