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
# package org.allbinary

DisposalUtil.jclass <- JR.newClass("DisposalUtil", function() JObject.jclass, function() list(),
    list(commonStrings = NULL), FALSE)
DisposalUtil.jcell_instance <- NULL
DisposalUtil.jclinitDone <- FALSE
DisposalUtil.jclinit <- function() {
    if (!DisposalUtil.jclinitDone) {
        DisposalUtil.jclinitDone <<- TRUE
        DisposalUtil.jcell_instance <<- DisposalUtil.jnew_0()
    }
    invisible(NULL)
}
DisposalUtil.jstatic_instance <- function() { DisposalUtil.jclinit(); DisposalUtil.jcell_instance }
DisposalUtil.jsetstatic_instance <- function(jvalue) { DisposalUtil.jclinit(); DisposalUtil.jcell_instance <<- jvalue; invisible(jvalue) }

DisposalUtil.jfields <- function(this) {
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
}
DisposalUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    DisposalUtil.jfields(this)
    invisible(this)
}
DisposalUtil.jnew_0 <- function() { this <- JR.newObject(DisposalUtil.jclass); DisposalUtil.jinit_0(this); this }

DisposalUtil.jm_getInstance_0 <- function() {
        return(DisposalUtil.jstatic_instance())
}

DisposalUtil.jvm_disposeImage_1 <- function(this, image) {
        if (is.null(image)) {
            return(invisible(NULL))
        }
        if (JR.send(image, "jm_isMutable_0")) {
            mutableImage <- image
            JR.send(this, "jm_disposeResource_1", JR.send(mutableImage, "jm_getImage_0"))
        } else {
            invisible(NULL)
        }
}
JR.defineMethod(DisposalUtil.jclass, "jm_disposeImage_1", DisposalUtil.jvm_disposeImage_1)

DisposalUtil.jvm_disposeResource_1 <- function(this, resource) {
        if (!JR.send(resource, "jm_isDisposed_0")) {
            JR.println(JR.str(JR.get(this$commonStrings, "CLOSE")))
            JR.send(resource, "jm_dispose_0")
        }
}
JR.defineMethod(DisposalUtil.jclass, "jm_disposeResource_1", DisposalUtil.jvm_disposeResource_1)



