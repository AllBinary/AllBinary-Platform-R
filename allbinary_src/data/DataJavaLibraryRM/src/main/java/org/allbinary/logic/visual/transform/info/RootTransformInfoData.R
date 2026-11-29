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

RootTransformInfoData.jclass <- JR.newClass("RootTransformInfoData", function() JObject.jclass, function() list(),
    list(), FALSE)
RootTransformInfoData.jcell_NAME <- NULL
RootTransformInfoData.jclinitDone <- FALSE
RootTransformInfoData.jclinit <- function() {
    if (!RootTransformInfoData.jclinitDone) {
        RootTransformInfoData.jclinitDone <<- TRUE
        RootTransformInfoData.jcell_NAME <<- "ROOT_TRANSFORM_INFO_NAME"
    }
    invisible(NULL)
}
RootTransformInfoData.jstatic_NAME <- function() { RootTransformInfoData.jclinit(); RootTransformInfoData.jcell_NAME }
RootTransformInfoData.jsetstatic_NAME <- function(jvalue) { RootTransformInfoData.jclinit(); RootTransformInfoData.jcell_NAME <<- jvalue; invisible(jvalue) }

RootTransformInfoData.jfields <- function(this) {
    invisible(NULL)
}

RootTransformInfoData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    RootTransformInfoData.jfields(this)
    invisible(this)
}
RootTransformInfoData.jnew_0 <- function() { this <- JR.newObject(RootTransformInfoData.jclass); RootTransformInfoData.jinit_0(this); this }



