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

SpinnerAI.jclass <- JR.newClass("SpinnerAI", function() BasicAI.jclass, function() list(),
    list(isEven = FALSE, direction = NULL), FALSE)
SpinnerAI.jclinitDone <- FALSE
SpinnerAI.jclinit <- function() {
    if (!SpinnerAI.jclinitDone) {
        SpinnerAI.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

SpinnerAI.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

SpinnerAI.jinit_3 <- function(this, direction, ownerLayerInterface, gameInput) {
        BasicAI.jinit_2(this, ownerLayerInterface, gameInput)
        SpinnerAI.jfields(this)
        this$direction <- direction
    invisible(this)
}
SpinnerAI.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(SpinnerAI.jclass); SpinnerAI.jinit_3(this, jp1, jp2, jp3); this }

SpinnerAI.jvm_processAI_1 <- function(this, allBinaryLayerManager) {
        if (this$isEven) {
            JR.sendSuper(SpinnerAI.jclass, this, "jm_processKeyAI_1", JR.aget(this$direction, 0))
            this$isEven <- FALSE
        } else {
            JR.sendSuper(SpinnerAI.jclass, this, "jm_processKeyAI_1", Canvas.jstatic_KEY_NUM1())
            this$isEven <- TRUE
        }
}
JR.defineMethod(SpinnerAI.jclass, "jm_processAI_1", SpinnerAI.jvm_processAI_1)



