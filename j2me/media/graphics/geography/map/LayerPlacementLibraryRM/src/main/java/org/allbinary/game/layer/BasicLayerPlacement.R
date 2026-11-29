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
# package org.allbinary.game.layer

BasicLayerPlacement.jclass <- JR.newClass("BasicLayerPlacement", function() JObject.jclass, function() list(),
    list(layerType = NULL, width = 0, height = 0), FALSE)
BasicLayerPlacement.jclinitDone <- FALSE
BasicLayerPlacement.jclinit <- function() {
    if (!BasicLayerPlacement.jclinitDone) {
        BasicLayerPlacement.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BasicLayerPlacement.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

BasicLayerPlacement.jinit_3 <- function(this, layerType, width, height) {
    JObject.jinit_0(this)
    BasicLayerPlacement.jfields(this)
        this$layerType <- layerType
        this$width <- width
        this$height <- height
    invisible(this)
}
BasicLayerPlacement.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(BasicLayerPlacement.jclass); BasicLayerPlacement.jinit_3(this, jp1, jp2, jp3); this }

BasicLayerPlacement.jvm_getWidth_0 <- function(this) {
        return(this$width)
}
JR.defineMethod(BasicLayerPlacement.jclass, "jm_getWidth_0", BasicLayerPlacement.jvm_getWidth_0)

BasicLayerPlacement.jvm_getHeight_0 <- function(this) {
        return(this$height)
}
JR.defineMethod(BasicLayerPlacement.jclass, "jm_getHeight_0", BasicLayerPlacement.jvm_getHeight_0)

BasicLayerPlacement.jvm_getLayerType_0 <- function(this) {
        return(this$layerType)
}
JR.defineMethod(BasicLayerPlacement.jclass, "jm_getLayerType_0", BasicLayerPlacement.jvm_getLayerType_0)

BasicLayerPlacement.jvm_setLayerType_1 <- function(this, layerType) {
        this$layerType <- layerType
}
JR.defineMethod(BasicLayerPlacement.jclass, "jm_setLayerType_1", BasicLayerPlacement.jvm_setLayerType_1)



