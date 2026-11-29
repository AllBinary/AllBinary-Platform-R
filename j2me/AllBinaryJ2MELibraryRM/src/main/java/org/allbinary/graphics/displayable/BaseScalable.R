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
# package org.allbinary.graphics.displayable

BaseScalable.jclass <- JR.newClass("BaseScalable", function() JObject.jclass, function() list(ScalableListener.jclass),
    list(), FALSE)
BaseScalable.jclinitDone <- FALSE
BaseScalable.jclinit <- function() {
    if (!BaseScalable.jclinitDone) {
        BaseScalable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BaseScalable.jfields <- function(this) {
    invisible(NULL)
}
BaseScalable.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    BaseScalable.jfields(this)
    invisible(this)
}
BaseScalable.jnew_0 <- function() { this <- JR.newObject(BaseScalable.jclass); BaseScalable.jinit_0(this); this }

BaseScalable.jvm_getRatio_1 <- function(this, ratio) {
        return(1)
}
JR.defineMethod(BaseScalable.jclass, "jm_getRatio_1", BaseScalable.jvm_getRatio_1)

BaseScalable.jvm_getLeft_1 <- function(this, xOffset) {
        return(JR.i32(-1))
}
JR.defineMethod(BaseScalable.jclass, "jm_getLeft_1", BaseScalable.jvm_getLeft_1)

BaseScalable.jvm_getTop_1 <- function(this, yOffset) {
        return(JR.i32(-1))
}
JR.defineMethod(BaseScalable.jclass, "jm_getTop_1", BaseScalable.jvm_getTop_1)

BaseScalable.jvm_scale_1 <- function(this, ratio) {
}
JR.defineMethod(BaseScalable.jclass, "jm_scale_1", BaseScalable.jvm_scale_1)



