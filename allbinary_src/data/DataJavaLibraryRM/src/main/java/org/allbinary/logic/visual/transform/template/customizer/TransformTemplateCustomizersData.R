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

TransformTemplateCustomizersData.jclass <- JR.newClass("TransformTemplateCustomizersData", function() JObject.jclass, function() list(),
    list(), FALSE)
TransformTemplateCustomizersData.jcell_NAME <- NULL
TransformTemplateCustomizersData.jclinitDone <- FALSE
TransformTemplateCustomizersData.jclinit <- function() {
    if (!TransformTemplateCustomizersData.jclinitDone) {
        TransformTemplateCustomizersData.jclinitDone <<- TRUE
        TransformTemplateCustomizersData.jcell_NAME <<- "TEMPLATE_CUSTOMIZERS_NAME"
    }
    invisible(NULL)
}
TransformTemplateCustomizersData.jstatic_NAME <- function() { TransformTemplateCustomizersData.jclinit(); TransformTemplateCustomizersData.jcell_NAME }
TransformTemplateCustomizersData.jsetstatic_NAME <- function(jvalue) { TransformTemplateCustomizersData.jclinit(); TransformTemplateCustomizersData.jcell_NAME <<- jvalue; invisible(jvalue) }

TransformTemplateCustomizersData.jfields <- function(this) {
    invisible(NULL)
}

TransformTemplateCustomizersData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    TransformTemplateCustomizersData.jfields(this)
    invisible(this)
}
TransformTemplateCustomizersData.jnew_0 <- function() { this <- JR.newObject(TransformTemplateCustomizersData.jclass); TransformTemplateCustomizersData.jinit_0(this); this }



