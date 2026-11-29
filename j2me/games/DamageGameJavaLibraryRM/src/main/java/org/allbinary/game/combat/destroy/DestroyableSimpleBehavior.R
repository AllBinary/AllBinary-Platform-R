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
# package org.allbinary.game.combat.destroy

DestroyableSimpleBehavior.jclass <- JR.newClass("DestroyableSimpleBehavior", function() DestroyableBaseBehavior.jclass, function() list(),
    list(ownerLayer = NULL, destroyed = FALSE), FALSE)
DestroyableSimpleBehavior.jclinitDone <- FALSE
DestroyableSimpleBehavior.jclinit <- function() {
    if (!DestroyableSimpleBehavior.jclinitDone) {
        DestroyableSimpleBehavior.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

DestroyableSimpleBehavior.jfields <- function(this) {
    invisible(NULL)
    this$destroyed <- FALSE
    invisible(NULL)
}

DestroyableSimpleBehavior.jinit_1 <- function(this, ownerLayer) {
    DestroyableBaseBehavior.jinit_0(this)
    DestroyableSimpleBehavior.jfields(this)
        this$ownerLayer <- ownerLayer
    invisible(this)
}
DestroyableSimpleBehavior.jnew_1 <- function(jp1) { this <- JR.newObject(DestroyableSimpleBehavior.jclass); DestroyableSimpleBehavior.jinit_1(this, jp1); this }

DestroyableSimpleBehavior.jvm_isDestroyed_0 <- function(this) {
        return(this$destroyed)
}
JR.defineMethod(DestroyableSimpleBehavior.jclass, "jm_isDestroyed_0", DestroyableSimpleBehavior.jvm_isDestroyed_0)

DestroyableSimpleBehavior.jvm_setDestroyed_1 <- function(this, destroyed) {
        this$destroyed <- destroyed
        if (JR.send(this, "jm_isDestroyed_0")) {
            JR.send(DestroyedLayerProcessor.jm_getInstance_0(), "jm_add_1", this$ownerLayer)
        }
}
JR.defineMethod(DestroyableSimpleBehavior.jclass, "jm_setDestroyed_1", DestroyableSimpleBehavior.jvm_setDestroyed_1)



