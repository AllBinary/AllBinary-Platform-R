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
# package org.allbinary.game.layer.pickup

CountedPickedUpLayerInterfaceFactory.jclass <- JR.newClass("CountedPickedUpLayerInterfaceFactory", function() PickedUpLayerInterfaceFactory.jclass, function() list(CountedPickedUpLayerInterfaceFactoryInterface.jclass),
    list(id = 0), FALSE)
CountedPickedUpLayerInterfaceFactory.jcell_NULL_COUNTED_PICKUP_LAYER_FACTORY <- NULL
CountedPickedUpLayerInterfaceFactory.jclinitDone <- FALSE
CountedPickedUpLayerInterfaceFactory.jclinit <- function() {
    if (!CountedPickedUpLayerInterfaceFactory.jclinitDone) {
        CountedPickedUpLayerInterfaceFactory.jclinitDone <<- TRUE
        CountedPickedUpLayerInterfaceFactory.jcell_NULL_COUNTED_PICKUP_LAYER_FACTORY <<- CountedPickedUpLayerInterfaceFactory.jnew_3(JR.get(PickedUpLayerTypeFactory.jm_getInstance_0(), "NONE"), IconLayer.jstatic_NULL_ICON_LAYER(), JR.send(NullAnimationFactory.jm_getFactoryInstance_0(), "jm_getInstance_1", 0))
    }
    invisible(NULL)
}
CountedPickedUpLayerInterfaceFactory.jstatic_NULL_COUNTED_PICKUP_LAYER_FACTORY <- function() { CountedPickedUpLayerInterfaceFactory.jclinit(); CountedPickedUpLayerInterfaceFactory.jcell_NULL_COUNTED_PICKUP_LAYER_FACTORY }
CountedPickedUpLayerInterfaceFactory.jsetstatic_NULL_COUNTED_PICKUP_LAYER_FACTORY <- function(jvalue) { CountedPickedUpLayerInterfaceFactory.jclinit(); CountedPickedUpLayerInterfaceFactory.jcell_NULL_COUNTED_PICKUP_LAYER_FACTORY <<- jvalue; invisible(jvalue) }

CountedPickedUpLayerInterfaceFactory.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

CountedPickedUpLayerInterfaceFactory.jinit_3 <- function(this, pickeUpLayerType, iconLayer, animationInterface) {
        PickedUpLayerInterfaceFactory.jinit_3(this, pickeUpLayerType, iconLayer, animationInterface)
        CountedPickedUpLayerInterfaceFactory.jfields(this)
        list <- JR.send(CountedPickedUpLayerInterfaceFactoryPool.jm_getInstance_0(), "jm_getList_0")
        this$id <- JR.send(list, "jm_size_0")
        JR.send(list, "jm_add_1", this)
    invisible(this)
}
CountedPickedUpLayerInterfaceFactory.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(CountedPickedUpLayerInterfaceFactory.jclass); CountedPickedUpLayerInterfaceFactory.jinit_3(this, jp1, jp2, jp3); this }

CountedPickedUpLayerInterfaceFactory.jvm_getNextInstance_4 <- function(this, hashtable, x, y, z) {
        JR.throw(Exception.jnew_1(JR.get(CommonStrings.jm_getInstance_0(), "NOT_IMPLEMENTED")))
}
JR.defineMethod(CountedPickedUpLayerInterfaceFactory.jclass, "jm_getNextInstance_4", CountedPickedUpLayerInterfaceFactory.jvm_getNextInstance_4)

CountedPickedUpLayerInterfaceFactory.jvm_getTotal_0 <- function(this) {
        return(JR.i32(-1))
}
JR.defineMethod(CountedPickedUpLayerInterfaceFactory.jclass, "jm_getTotal_0", CountedPickedUpLayerInterfaceFactory.jvm_getTotal_0)

CountedPickedUpLayerInterfaceFactory.jvm_getId_0 <- function(this) {
        return(this$id)
}
JR.defineMethod(CountedPickedUpLayerInterfaceFactory.jclass, "jm_getId_0", CountedPickedUpLayerInterfaceFactory.jvm_getId_0)



