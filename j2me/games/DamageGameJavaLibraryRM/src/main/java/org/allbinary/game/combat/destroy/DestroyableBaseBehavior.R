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

DestroyableBaseBehavior.jclass <- JR.newClass("DestroyableBaseBehavior", function() JObject.jclass, function() list(DestroyableInterface.jclass),
    list(), FALSE)
DestroyableBaseBehavior.jcell_instance <- NULL
DestroyableBaseBehavior.jclinitDone <- FALSE
DestroyableBaseBehavior.jclinit <- function() {
    if (!DestroyableBaseBehavior.jclinitDone) {
        DestroyableBaseBehavior.jclinitDone <<- TRUE
        DestroyableBaseBehavior.jcell_instance <<- DestroyableBaseBehavior.jnew_0()
    }
    invisible(NULL)
}
DestroyableBaseBehavior.jstatic_instance <- function() { DestroyableBaseBehavior.jclinit(); DestroyableBaseBehavior.jcell_instance }
DestroyableBaseBehavior.jsetstatic_instance <- function(jvalue) { DestroyableBaseBehavior.jclinit(); DestroyableBaseBehavior.jcell_instance <<- jvalue; invisible(jvalue) }

DestroyableBaseBehavior.jfields <- function(this) {
    invisible(NULL)
}
DestroyableBaseBehavior.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    DestroyableBaseBehavior.jfields(this)
    invisible(this)
}
DestroyableBaseBehavior.jnew_0 <- function() { this <- JR.newObject(DestroyableBaseBehavior.jclass); DestroyableBaseBehavior.jinit_0(this); this }

DestroyableBaseBehavior.jm_getInstance_0 <- function() {
        return(DestroyableBaseBehavior.jstatic_instance())
}

DestroyableBaseBehavior.jvm_getName_0 <- function(this) {
        return(JR.className(this))
}
JR.defineMethod(DestroyableBaseBehavior.jclass, "jm_getName_0", DestroyableBaseBehavior.jvm_getName_0)

DestroyableBaseBehavior.jvm_isDestroyed_0 <- function(this) {
        JR.throw(Exception.jnew_1(JR.get(CommonStrings.jm_getInstance_0(), "NOT_IMPLEMENTED")))
}
JR.defineMethod(DestroyableBaseBehavior.jclass, "jm_isDestroyed_0", DestroyableBaseBehavior.jvm_isDestroyed_0)

DestroyableBaseBehavior.jvm_setDestroyed_1 <- function(this, destroyed) {
}
JR.defineMethod(DestroyableBaseBehavior.jclass, "jm_setDestroyed_1", DestroyableBaseBehavior.jvm_setDestroyed_1)



