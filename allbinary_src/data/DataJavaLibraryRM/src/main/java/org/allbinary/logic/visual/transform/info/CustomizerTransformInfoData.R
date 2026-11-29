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

CustomizerTransformInfoData.jclass <- JR.newClass("CustomizerTransformInfoData", function() JObject.jclass, function() list(),
    list(), FALSE)
CustomizerTransformInfoData.jcell_NAME <- NULL
CustomizerTransformInfoData.jclinitDone <- FALSE
CustomizerTransformInfoData.jclinit <- function() {
    if (!CustomizerTransformInfoData.jclinitDone) {
        CustomizerTransformInfoData.jclinitDone <<- TRUE
        CustomizerTransformInfoData.jcell_NAME <<- "CUSTOMIZER_TRANSFORM_INFO_NAME"
    }
    invisible(NULL)
}
CustomizerTransformInfoData.jstatic_NAME <- function() { CustomizerTransformInfoData.jclinit(); CustomizerTransformInfoData.jcell_NAME }
CustomizerTransformInfoData.jsetstatic_NAME <- function(jvalue) { CustomizerTransformInfoData.jclinit(); CustomizerTransformInfoData.jcell_NAME <<- jvalue; invisible(jvalue) }

CustomizerTransformInfoData.jfields <- function(this) {
    invisible(NULL)
}

CustomizerTransformInfoData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    CustomizerTransformInfoData.jfields(this)
    invisible(this)
}
CustomizerTransformInfoData.jnew_0 <- function() { this <- JR.newObject(CustomizerTransformInfoData.jclass); CustomizerTransformInfoData.jinit_0(this); this }



