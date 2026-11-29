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
# package org.allbinary.logic.visual.transform.info.viewObject

TransformInfoObjectData.jclass <- JR.newClass("TransformInfoObjectData", function() JObject.jclass, function() list(),
    list(UNCRYPTED_EXTENSION = NULL, ENCRYPTED_EXTENSION = NULL), FALSE)
TransformInfoObjectData.jcell_instance <- NULL
TransformInfoObjectData.jclinitDone <- FALSE
TransformInfoObjectData.jclinit <- function() {
    if (!TransformInfoObjectData.jclinitDone) {
        TransformInfoObjectData.jclinitDone <<- TRUE
        TransformInfoObjectData.jcell_instance <<- TransformInfoObjectData.jnew_0()
    }
    invisible(NULL)
}
TransformInfoObjectData.jstatic_instance <- function() { TransformInfoObjectData.jclinit(); TransformInfoObjectData.jcell_instance }
TransformInfoObjectData.jsetstatic_instance <- function(jvalue) { TransformInfoObjectData.jclinit(); TransformInfoObjectData.jcell_instance <<- jvalue; invisible(jvalue) }

TransformInfoObjectData.jfields <- function(this) {
    this$UNCRYPTED_EXTENSION <- "class"
    this$ENCRYPTED_EXTENSION <- "abw"
    invisible(NULL)
}

TransformInfoObjectData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    TransformInfoObjectData.jfields(this)
    invisible(this)
}
TransformInfoObjectData.jnew_0 <- function() { this <- JR.newObject(TransformInfoObjectData.jclass); TransformInfoObjectData.jinit_0(this); this }

TransformInfoObjectData.jm_getInstance_0 <- function() {
        return(TransformInfoObjectData.jstatic_instance())
}



