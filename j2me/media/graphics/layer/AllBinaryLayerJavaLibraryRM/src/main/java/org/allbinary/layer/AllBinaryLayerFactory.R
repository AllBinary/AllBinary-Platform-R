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
# package org.allbinary.layer

AllBinaryLayerFactory.jclass <- JR.newClass("AllBinaryLayerFactory", function() JObject.jclass, function() list(AllBinaryLayerFactoryInterface.jclass),
    list(rectangle = NULL), FALSE)
AllBinaryLayerFactory.jclinitDone <- FALSE
AllBinaryLayerFactory.jclinit <- function() {
    if (!AllBinaryLayerFactory.jclinitDone) {
        AllBinaryLayerFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AllBinaryLayerFactory.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

AllBinaryLayerFactory.jinit_1 <- function(this, rectangle) {
    JObject.jinit_0(this)
    AllBinaryLayerFactory.jfields(this)
        this$rectangle <- rectangle
    invisible(this)
}
AllBinaryLayerFactory.jnew_1 <- function(jp1) { this <- JR.newObject(AllBinaryLayerFactory.jclass); AllBinaryLayerFactory.jinit_1(this, jp1); this }

AllBinaryLayerFactory.jvm_getInstance_0 <- function(this) {
        return(AllBinaryLayer.jnew_3(JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), this$rectangle, ViewPosition.jm_getInstanceD_0()))
}
JR.defineMethod(AllBinaryLayerFactory.jclass, "jm_getInstance_0", AllBinaryLayerFactory.jvm_getInstance_0)



