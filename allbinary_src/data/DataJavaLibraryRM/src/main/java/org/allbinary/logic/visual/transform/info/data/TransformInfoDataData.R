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
# package org.allbinary.logic.visual.transform.info.data

TransformInfoDataData.jclass <- JR.newClass("TransformInfoDataData", function() JObject.jclass, function() list(),
    list(UNCRYPTED_EXTENSION = NULL, ENCRYPTED_EXTENSION = NULL), FALSE)
TransformInfoDataData.jcell_instance <- NULL
TransformInfoDataData.jclinitDone <- FALSE
TransformInfoDataData.jclinit <- function() {
    if (!TransformInfoDataData.jclinitDone) {
        TransformInfoDataData.jclinitDone <<- TRUE
        TransformInfoDataData.jcell_instance <<- TransformInfoDataData.jnew_0()
    }
    invisible(NULL)
}
TransformInfoDataData.jstatic_instance <- function() { TransformInfoDataData.jclinit(); TransformInfoDataData.jcell_instance }
TransformInfoDataData.jsetstatic_instance <- function(jvalue) { TransformInfoDataData.jclinit(); TransformInfoDataData.jcell_instance <<- jvalue; invisible(jvalue) }

TransformInfoDataData.jfields <- function(this) {
    this$UNCRYPTED_EXTENSION <- JR.get(CommonDataFileStrings.jm_getInstance_0(), "UNCRYPTED_EXTENSION")
    this$ENCRYPTED_EXTENSION <- JR.get(CommonDataFileStrings.jm_getInstance_0(), "ENCRYPTED_EXTENSION")
    invisible(NULL)
}

TransformInfoDataData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    TransformInfoDataData.jfields(this)
    invisible(this)
}
TransformInfoDataData.jnew_0 <- function() { this <- JR.newObject(TransformInfoDataData.jclass); TransformInfoDataData.jinit_0(this); this }

TransformInfoDataData.jm_getInstance_0 <- function() {
        return(TransformInfoDataData.jstatic_instance())
}



