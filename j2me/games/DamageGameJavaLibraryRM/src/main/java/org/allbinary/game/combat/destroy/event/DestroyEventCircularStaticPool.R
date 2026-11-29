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

DestroyEventCircularStaticPool.jclass <- JR.newClass("DestroyEventCircularStaticPool", function() JObject.jclass, function() list(),
    list(EVENT_POOL = NULL), FALSE)
DestroyEventCircularStaticPool.jcell_instance <- NULL
DestroyEventCircularStaticPool.jclinitDone <- FALSE
DestroyEventCircularStaticPool.jclinit <- function() {
    if (!DestroyEventCircularStaticPool.jclinitDone) {
        DestroyEventCircularStaticPool.jclinitDone <<- TRUE
        DestroyEventCircularStaticPool.jcell_instance <<- DestroyEventCircularStaticPool.jnew_0()
    }
    invisible(NULL)
}
DestroyEventCircularStaticPool.jstatic_instance <- function() { DestroyEventCircularStaticPool.jclinit(); DestroyEventCircularStaticPool.jcell_instance }
DestroyEventCircularStaticPool.jsetstatic_instance <- function(jvalue) { DestroyEventCircularStaticPool.jclinit(); DestroyEventCircularStaticPool.jcell_instance <<- jvalue; invisible(jvalue) }

DestroyEventCircularStaticPool.jfields <- function(this) {
    this$EVENT_POOL <- AllBinaryEventCircularPool.jnew_1(20)
    invisible(NULL)
}

DestroyEventCircularStaticPool.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    DestroyEventCircularStaticPool.jfields(this)
    invisible(this)
}
DestroyEventCircularStaticPool.jnew_0 <- function() { this <- JR.newObject(DestroyEventCircularStaticPool.jclass); DestroyEventCircularStaticPool.jinit_0(this); this }

DestroyEventCircularStaticPool.jm_getInstance_0 <- function() {
        return(DestroyEventCircularStaticPool.jstatic_instance())
}

DestroyEventCircularStaticPool.jvm_init_1 <- function(this, combatGameCanvas) {
        JR.send(this$EVENT_POOL, "jm_initAllBinaryEventCircularPool_1", DestroyEventFactory.jnew_1(combatGameCanvas))
}
JR.defineMethod(DestroyEventCircularStaticPool.jclass, "jm_init_1", DestroyEventCircularStaticPool.jvm_init_1)

DestroyEventCircularStaticPool.jvm_getInstanceForLayer_1 <- function(this, layerInterface) {
        destroyedEvent <- JR.send(this$EVENT_POOL, "jm_getNextInstance_0")
        JR.send(destroyedEvent, "jm_setLayerInterfaceForCircularStaticPool_1", layerInterface)
        return(destroyedEvent)
}
JR.defineMethod(DestroyEventCircularStaticPool.jclass, "jm_getInstanceForLayer_1", DestroyEventCircularStaticPool.jvm_getInstanceForLayer_1)



