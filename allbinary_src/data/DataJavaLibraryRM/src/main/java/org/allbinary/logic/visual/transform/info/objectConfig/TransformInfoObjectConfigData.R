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
# package org.allbinary.logic.visual.transform.info.objectConfig

TransformInfoObjectConfigData.jclass <- JR.newClass("TransformInfoObjectConfigData", function() JObject.jclass, function() list(),
    list(NAME = NULL, VARKEY = NULL, UNCRYPTED_EXTENSION = NULL, ENCRYPTED_EXTENSION = NULL), FALSE)
TransformInfoObjectConfigData.jcell_instance <- NULL
TransformInfoObjectConfigData.jclinitDone <- FALSE
TransformInfoObjectConfigData.jclinit <- function() {
    if (!TransformInfoObjectConfigData.jclinitDone) {
        TransformInfoObjectConfigData.jclinitDone <<- TRUE
        TransformInfoObjectConfigData.jcell_instance <<- TransformInfoObjectConfigData.jnew_0()
    }
    invisible(NULL)
}
TransformInfoObjectConfigData.jstatic_instance <- function() { TransformInfoObjectConfigData.jclinit(); TransformInfoObjectConfigData.jcell_instance }
TransformInfoObjectConfigData.jsetstatic_instance <- function(jvalue) { TransformInfoObjectConfigData.jclinit(); TransformInfoObjectConfigData.jcell_instance <<- jvalue; invisible(jvalue) }

TransformInfoObjectConfigData.jfields <- function(this) {
    this$NAME <- "OBJECTCONFIG_NAME"
    this$VARKEY <- "$"
    this$UNCRYPTED_EXTENSION <- JR.get(CommonDataFileStrings.jm_getInstance_0(), "UNCRYPTED_EXTENSION")
    this$ENCRYPTED_EXTENSION <- JR.get(CommonDataFileStrings.jm_getInstance_0(), "ENCRYPTED_EXTENSION")
    invisible(NULL)
}

TransformInfoObjectConfigData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    TransformInfoObjectConfigData.jfields(this)
    invisible(this)
}
TransformInfoObjectConfigData.jnew_0 <- function() { this <- JR.newObject(TransformInfoObjectConfigData.jclass); TransformInfoObjectConfigData.jinit_0(this); this }

TransformInfoObjectConfigData.jm_getInstance_0 <- function() {
        return(TransformInfoObjectConfigData.jstatic_instance())
}



