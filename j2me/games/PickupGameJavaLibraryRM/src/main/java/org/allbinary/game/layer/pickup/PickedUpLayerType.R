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

PickedUpLayerType.jclass <- JR.newClass("PickedUpLayerType", function() JObject.jclass, function() list(),
    list(name = NULL), FALSE)
PickedUpLayerType.jclinitDone <- FALSE
PickedUpLayerType.jclinit <- function() {
    if (!PickedUpLayerType.jclinitDone) {
        PickedUpLayerType.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PickedUpLayerType.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

PickedUpLayerType.jinit_1 <- function(this, name) {
    JObject.jinit_0(this)
    PickedUpLayerType.jfields(this)
        this$name <- name
    invisible(this)
}
PickedUpLayerType.jnew_1 <- function(jp1) { this <- JR.newObject(PickedUpLayerType.jclass); PickedUpLayerType.jinit_1(this, jp1); this }

PickedUpLayerType.jvm_toString_0 <- function(this) {
        return(this$name)
}
JR.defineMethod(PickedUpLayerType.jclass, "jm_toString_0", PickedUpLayerType.jvm_toString_0)



