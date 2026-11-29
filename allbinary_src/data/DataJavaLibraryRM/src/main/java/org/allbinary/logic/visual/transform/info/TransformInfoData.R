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

TransformInfoData.jclass <- JR.newClass("TransformInfoData", function() JObject.jclass, function() list(),
    list(PARENT = NULL, MAPPED = NULL, NAME = NULL, DESCRIPTION = NULL, CATEGORY = NULL, OBJECTFILENAME = NULL, OBJECT = NULL, OBJECTCONFIGFILENAME = NULL, OBJECTCONFIG = NULL, TEMPLATEFILENAME = NULL, TEMPLATE = NULL, DATAFILENAME = NULL, DATA = NULL, LABEL = NULL, OWNER = NULL, PARTIAL = NULL), FALSE)
TransformInfoData.jcell_instance <- NULL
TransformInfoData.jclinitDone <- FALSE
TransformInfoData.jclinit <- function() {
    if (!TransformInfoData.jclinitDone) {
        TransformInfoData.jclinitDone <<- TRUE
        TransformInfoData.jcell_instance <<- TransformInfoData.jnew_0()
    }
    invisible(NULL)
}
TransformInfoData.jstatic_instance <- function() { TransformInfoData.jclinit(); TransformInfoData.jcell_instance }
TransformInfoData.jsetstatic_instance <- function(jvalue) { TransformInfoData.jclinit(); TransformInfoData.jcell_instance <<- jvalue; invisible(jvalue) }

TransformInfoData.jfields <- function(this) {
    this$PARENT <- "TRANSFORM_INFO_PARENT"
    this$MAPPED <- "TRANSFORM_INFO_MAPPED"
    this$NAME <- "TRANSFORM_INFO_NAME"
    this$DESCRIPTION <- "TRANSFORM_INFO_DESCRIPTION"
    this$CATEGORY <- "TRANSFORM_INFO_CATEGORY"
    this$OBJECTFILENAME <- "TRANSFORM_INFO_OBJECTFILENAME"
    this$OBJECT <- "TRANSFORM_INFO_OBJECT"
    this$OBJECTCONFIGFILENAME <- "TRANSFORM_INFO_OBJECTCONFIGFILENAME"
    this$OBJECTCONFIG <- "TRANSFORM_INFO_OBJECTCONFIG"
    this$TEMPLATEFILENAME <- "TRANSFORM_INFO_TEMPLATEFILENAME"
    this$TEMPLATE <- "TRANSFORM_INFO_TEMPLATE"
    this$DATAFILENAME <- "TRANSFORM_INFO_DATAFILENAME"
    this$DATA <- "TRANSFORM_INFO_DATA"
    this$LABEL <- "TRANSFORM_INFO_LABEL"
    this$OWNER <- JR.concat("OWNER_", JR.str(this$NAME))
    this$PARTIAL <- JR.concat("PARTIAL_", JR.str(this$NAME))
    invisible(NULL)
}

TransformInfoData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    TransformInfoData.jfields(this)
    invisible(this)
}
TransformInfoData.jnew_0 <- function() { this <- JR.newObject(TransformInfoData.jclass); TransformInfoData.jinit_0(this); this }

TransformInfoData.jm_getInstance_0 <- function() {
        return(TransformInfoData.jstatic_instance())
}



