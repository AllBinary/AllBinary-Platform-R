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
# package org.allbinary.logic.visual.transform.info.template

TransformInfoTemplateData.jclass <- JR.newClass("TransformInfoTemplateData", function() JObject.jclass, function() list(),
    list(UNCRYPTED_EXTENSION = NULL, ENCRYPTED_EXTENSION = NULL), FALSE)
TransformInfoTemplateData.jcell_instance <- NULL
TransformInfoTemplateData.jclinitDone <- FALSE
TransformInfoTemplateData.jclinit <- function() {
    if (!TransformInfoTemplateData.jclinitDone) {
        TransformInfoTemplateData.jclinitDone <<- TRUE
        TransformInfoTemplateData.jcell_instance <<- TransformInfoTemplateData.jnew_0()
    }
    invisible(NULL)
}
TransformInfoTemplateData.jstatic_instance <- function() { TransformInfoTemplateData.jclinit(); TransformInfoTemplateData.jcell_instance }
TransformInfoTemplateData.jsetstatic_instance <- function(jvalue) { TransformInfoTemplateData.jclinit(); TransformInfoTemplateData.jcell_instance <<- jvalue; invisible(jvalue) }

TransformInfoTemplateData.jfields <- function(this) {
    this$UNCRYPTED_EXTENSION <- "xsl"
    this$ENCRYPTED_EXTENSION <- "abv"
    invisible(NULL)
}

TransformInfoTemplateData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    TransformInfoTemplateData.jfields(this)
    invisible(this)
}
TransformInfoTemplateData.jnew_0 <- function() { this <- JR.newObject(TransformInfoTemplateData.jclass); TransformInfoTemplateData.jinit_0(this); this }

TransformInfoTemplateData.jm_getInstance_0 <- function() {
        return(TransformInfoTemplateData.jstatic_instance())
}



