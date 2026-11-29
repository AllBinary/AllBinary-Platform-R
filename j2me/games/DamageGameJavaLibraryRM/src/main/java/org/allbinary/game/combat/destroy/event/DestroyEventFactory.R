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
# package org.allbinary.game.combat.destroy.event

DestroyEventFactory.jclass <- JR.newClass("DestroyEventFactory", function() JObject.jclass, function() list(AllBinaryEventObjectFactoryInterface.jclass),
    list(combatGameCanvas = NULL), FALSE)
DestroyEventFactory.jclinitDone <- FALSE
DestroyEventFactory.jclinit <- function() {
    if (!DestroyEventFactory.jclinitDone) {
        DestroyEventFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

DestroyEventFactory.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

DestroyEventFactory.jinit_1 <- function(this, combatGameCanvas) {
    JObject.jinit_0(this)
    DestroyEventFactory.jfields(this)
        this$combatGameCanvas <- combatGameCanvas
    invisible(this)
}
DestroyEventFactory.jnew_1 <- function(jp1) { this <- JR.newObject(DestroyEventFactory.jclass); DestroyEventFactory.jinit_1(this, jp1); this }

DestroyEventFactory.jvm_getInstance_0 <- function(this) {
        return(DestroyedEvent.jnew_1(this$combatGameCanvas))
}
JR.defineMethod(DestroyEventFactory.jclass, "jm_getInstance_0", DestroyEventFactory.jvm_getInstance_0)



