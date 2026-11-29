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
# package org.allbinary.logic.visual.transform.info

TransformInfosData.jclass <- JR.newClass("TransformInfosData", function() JObject.jclass, function() list(),
    list(NAME = NULL, GROUP = NULL, ALL = NULL, PREVIEW = NULL, SMALL_PREVIEW = NULL), FALSE)
TransformInfosData.jcell_instance <- NULL
TransformInfosData.jclinitDone <- FALSE
TransformInfosData.jclinit <- function() {
    if (!TransformInfosData.jclinitDone) {
        TransformInfosData.jclinitDone <<- TRUE
        TransformInfosData.jcell_instance <<- TransformInfosData.jnew_0()
    }
    invisible(NULL)
}
TransformInfosData.jstatic_instance <- function() { TransformInfosData.jclinit(); TransformInfosData.jcell_instance }
TransformInfosData.jsetstatic_instance <- function(jvalue) { TransformInfosData.jclinit(); TransformInfosData.jcell_instance <<- jvalue; invisible(jvalue) }

TransformInfosData.jfields <- function(this) {
    this$NAME <- "TRANSFORM_INFOS_NAME"
    this$GROUP <- "TRANSFORM_INFOS_GROUP"
    this$ALL <- "TRANSFORM_INFOS_ALL"
    this$PREVIEW <- "TRANSFORM_INFOS_PREVIEW"
    this$SMALL_PREVIEW <- "TRANSFORM_INFOS_SMALL_PREVIEW"
    invisible(NULL)
}

TransformInfosData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    TransformInfosData.jfields(this)
    invisible(this)
}
TransformInfosData.jnew_0 <- function() { this <- JR.newObject(TransformInfosData.jclass); TransformInfosData.jinit_0(this); this }

TransformInfosData.jm_getInstance_0 <- function() {
        return(TransformInfosData.jstatic_instance())
}



