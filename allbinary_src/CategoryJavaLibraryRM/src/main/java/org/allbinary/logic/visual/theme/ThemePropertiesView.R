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
# package org.allbinary.logic.visual.theme

ThemePropertiesView.jclass <- JR.newClass("ThemePropertiesView", function() JObject.jclass, function() list(DomNodeInterface.jclass),
    list(themeInterface = NULL), FALSE)
ThemePropertiesView.jclinitDone <- FALSE
ThemePropertiesView.jclinit <- function() {
    if (!ThemePropertiesView.jclinitDone) {
        ThemePropertiesView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ThemePropertiesView.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

ThemePropertiesView.jinit_1 <- function(this, themeInterface) {
    JObject.jinit_0(this)
    ThemePropertiesView.jfields(this)
        this$themeInterface <- themeInterface
    invisible(this)
}
ThemePropertiesView.jnew_1 <- function(jp1) { this <- JR.newObject(ThemePropertiesView.jclass); ThemePropertiesView.jinit_1(this, jp1); this }

ThemePropertiesView.jvm_toXmlNode_1 <- function(this, document) {
        node <- ModDomHelper.jm_createNameValueNodes_3(document, JR.get(ThemeData.jm_getInstance_0(), "NAME"), JR.send(this$themeInterface, "jm_toHashMap_0"))
        return(node)
}
JR.defineMethod(ThemePropertiesView.jclass, "jm_toXmlNode_1", ThemePropertiesView.jvm_toXmlNode_1)



