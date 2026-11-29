# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.thread

BaseImageLoadingProcessor.jclass <- JR.newClass("BaseImageLoadingProcessor", function() JObject.jclass, function() list(),
    list(), FALSE)
BaseImageLoadingProcessor.jcell_instance <- NULL
BaseImageLoadingProcessor.jclinitDone <- FALSE
BaseImageLoadingProcessor.jclinit <- function() {
    if (!BaseImageLoadingProcessor.jclinitDone) {
        BaseImageLoadingProcessor.jclinitDone <<- TRUE
        BaseImageLoadingProcessor.jcell_instance <<- BaseImageLoadingProcessor.jnew_0()
    }
    invisible(NULL)
}
BaseImageLoadingProcessor.jstatic_instance <- function() { BaseImageLoadingProcessor.jclinit(); BaseImageLoadingProcessor.jcell_instance }
BaseImageLoadingProcessor.jsetstatic_instance <- function(jvalue) { BaseImageLoadingProcessor.jclinit(); BaseImageLoadingProcessor.jcell_instance <<- jvalue; invisible(jvalue) }

BaseImageLoadingProcessor.jfields <- function(this) {
    invisible(NULL)
}
BaseImageLoadingProcessor.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    BaseImageLoadingProcessor.jfields(this)
    invisible(this)
}
BaseImageLoadingProcessor.jnew_0 <- function() { this <- JR.newObject(BaseImageLoadingProcessor.jclass); BaseImageLoadingProcessor.jinit_0(this); this }

BaseImageLoadingProcessor.jm_getInstance_0 <- function() {
        return(BaseImageLoadingProcessor.jstatic_instance())
}

BaseImageLoadingProcessor.jvm_runTask_0 <- function(this) {
}
JR.defineMethod(BaseImageLoadingProcessor.jclass, "jm_runTask_0", BaseImageLoadingProcessor.jvm_runTask_0)



