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

GeneratorTransformInfoData.jclass <- JR.newClass("GeneratorTransformInfoData", function() JObject.jclass, function() list(),
    list(), FALSE)
GeneratorTransformInfoData.jcell_NAME <- NULL
GeneratorTransformInfoData.jclinitDone <- FALSE
GeneratorTransformInfoData.jclinit <- function() {
    if (!GeneratorTransformInfoData.jclinitDone) {
        GeneratorTransformInfoData.jclinitDone <<- TRUE
        GeneratorTransformInfoData.jcell_NAME <<- "GENERATOR_TRANSFORM_INFO_NAME"
    }
    invisible(NULL)
}
GeneratorTransformInfoData.jstatic_NAME <- function() { GeneratorTransformInfoData.jclinit(); GeneratorTransformInfoData.jcell_NAME }
GeneratorTransformInfoData.jsetstatic_NAME <- function(jvalue) { GeneratorTransformInfoData.jclinit(); GeneratorTransformInfoData.jcell_NAME <<- jvalue; invisible(jvalue) }

GeneratorTransformInfoData.jfields <- function(this) {
    invisible(NULL)
}

GeneratorTransformInfoData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    GeneratorTransformInfoData.jfields(this)
    invisible(this)
}
GeneratorTransformInfoData.jnew_0 <- function() { this <- JR.newObject(GeneratorTransformInfoData.jclass); GeneratorTransformInfoData.jinit_0(this); this }



