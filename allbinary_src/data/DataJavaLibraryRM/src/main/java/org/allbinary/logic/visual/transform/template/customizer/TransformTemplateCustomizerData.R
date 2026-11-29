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
# package org.allbinary.logic.visual.transform.template.customizer

TransformTemplateCustomizerData.jclass <- JR.newClass("TransformTemplateCustomizerData", function() JObject.jclass, function() list(),
    list(), FALSE)
TransformTemplateCustomizerData.jcell_NAME <- NULL
TransformTemplateCustomizerData.jclinitDone <- FALSE
TransformTemplateCustomizerData.jclinit <- function() {
    if (!TransformTemplateCustomizerData.jclinitDone) {
        TransformTemplateCustomizerData.jclinitDone <<- TRUE
        TransformTemplateCustomizerData.jcell_NAME <<- "TEMPLATE_CUSTOMIZER_NAME"
    }
    invisible(NULL)
}
TransformTemplateCustomizerData.jstatic_NAME <- function() { TransformTemplateCustomizerData.jclinit(); TransformTemplateCustomizerData.jcell_NAME }
TransformTemplateCustomizerData.jsetstatic_NAME <- function(jvalue) { TransformTemplateCustomizerData.jclinit(); TransformTemplateCustomizerData.jcell_NAME <<- jvalue; invisible(jvalue) }

TransformTemplateCustomizerData.jfields <- function(this) {
    invisible(NULL)
}

TransformTemplateCustomizerData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    TransformTemplateCustomizerData.jfields(this)
    invisible(this)
}
TransformTemplateCustomizerData.jnew_0 <- function() { this <- JR.newObject(TransformTemplateCustomizerData.jclass); TransformTemplateCustomizerData.jinit_0(this); this }



