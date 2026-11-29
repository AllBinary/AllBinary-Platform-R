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
# package org.allbinary.business.user.commerce.inventory.item.option

XmlOptionItemData.jclass <- JR.newClass("XmlOptionItemData", function() JObject.jclass, function() list(),
    list(), FALSE)
XmlOptionItemData.jcell_XML_FILE_STATUS <- NULL
XmlOptionItemData.jcell_OPTION_XML_FILE <- NULL
XmlOptionItemData.jclinitDone <- FALSE
XmlOptionItemData.jclinit <- function() {
    if (!XmlOptionItemData.jclinitDone) {
        XmlOptionItemData.jclinitDone <<- TRUE
        XmlOptionItemData.jcell_XML_FILE_STATUS <<- "XMLOPTIONITEM_XML_FILE_STATUS"
        XmlOptionItemData.jcell_OPTION_XML_FILE <<- "XMLOPTIONITEM_OPTION_XML_FILE"
    }
    invisible(NULL)
}
XmlOptionItemData.jstatic_XML_FILE_STATUS <- function() { XmlOptionItemData.jclinit(); XmlOptionItemData.jcell_XML_FILE_STATUS }
XmlOptionItemData.jsetstatic_XML_FILE_STATUS <- function(jvalue) { XmlOptionItemData.jclinit(); XmlOptionItemData.jcell_XML_FILE_STATUS <<- jvalue; invisible(jvalue) }
XmlOptionItemData.jstatic_OPTION_XML_FILE <- function() { XmlOptionItemData.jclinit(); XmlOptionItemData.jcell_OPTION_XML_FILE }
XmlOptionItemData.jsetstatic_OPTION_XML_FILE <- function(jvalue) { XmlOptionItemData.jclinit(); XmlOptionItemData.jcell_OPTION_XML_FILE <<- jvalue; invisible(jvalue) }

XmlOptionItemData.jfields <- function(this) {
    invisible(NULL)
}
XmlOptionItemData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    XmlOptionItemData.jfields(this)
    invisible(this)
}
XmlOptionItemData.jnew_0 <- function() { this <- JR.newObject(XmlOptionItemData.jclass); XmlOptionItemData.jinit_0(this); this }



