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
# package admin.tags

XmlOptionItemsTag.jclass <- JR.newClass("XmlOptionItemsTag", function() TableTag.jclass, function() list(),
    list(), FALSE)
XmlOptionItemsTag.jclinitDone <- FALSE
XmlOptionItemsTag.jclinit <- function() {
    if (!XmlOptionItemsTag.jclinitDone) {
        XmlOptionItemsTag.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

XmlOptionItemsTag.jfields <- function(this) {
    invisible(NULL)
}

XmlOptionItemsTag.jinit_0 <- function(this) {
    TableTag.jinit_0(this)
    XmlOptionItemsTag.jfields(this)
        JR.send(this, "jm_setTagHelperFactory_1", XmlOptionItemsHelperFactory.jnew_0())
        JR.send(this, "jm_setTagRequestHelperFactory_1", XmlOptionItemsRequestHelperFactory.jnew_0())
    invisible(this)
}
XmlOptionItemsTag.jnew_0 <- function() { this <- JR.newObject(XmlOptionItemsTag.jclass); XmlOptionItemsTag.jinit_0(this); this }



