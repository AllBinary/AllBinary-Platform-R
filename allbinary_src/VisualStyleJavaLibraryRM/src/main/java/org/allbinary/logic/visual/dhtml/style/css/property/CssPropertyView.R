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
# package org.allbinary.logic.visual.dhtml.style.css.property

CssPropertyView.jclass <- JR.newClass("CssPropertyView", function() JObject.jclass, function() list(DomNodeInterface.jclass),
    list(commonStrings = NULL, cssProperty = NULL), FALSE)
CssPropertyView.jclinitDone <- FALSE
CssPropertyView.jclinit <- function() {
    if (!CssPropertyView.jclinitDone) {
        CssPropertyView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CssPropertyView.jfields <- function(this) {
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

CssPropertyView.jinit_1 <- function(this, jp1) {
    invisible(this)
}
CssPropertyView.jnew_1 <- function(jp1) { this <- JR.newObject(CssPropertyView.jclass); CssPropertyView.jinit_1(this, jp1); this }

CssPropertyView.jvm_getProperty_0 <- function(this) {
        return(this$cssProperty)
}
JR.defineMethod(CssPropertyView.jclass, "jm_getProperty_0", CssPropertyView.jvm_getProperty_0)

CssPropertyView.jvm_toXmlNode_1 <- function(this, document) {
        return(JR.send(this$cssProperty, "jm_toXmlNode_1", document))
}
JR.defineMethod(CssPropertyView.jclass, "jm_toXmlNode_1", CssPropertyView.jvm_toXmlNode_1)



