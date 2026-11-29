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
# package org.allbinary.business.user.commerce.inventory.item.custom

CustomItemData.jclass <- JR.newClass("CustomItemData", function() JObject.jclass, function() list(),
    list(), FALSE)
CustomItemData.jcell_PACKAGE <- NULL
CustomItemData.jclinitDone <- FALSE
CustomItemData.jclinit <- function() {
    if (!CustomItemData.jclinitDone) {
        CustomItemData.jclinitDone <<- TRUE
        CustomItemData.jcell_PACKAGE <<- "CUSTOMITEM_PACKAGE"
    }
    invisible(NULL)
}
CustomItemData.jstatic_PACKAGE <- function() { CustomItemData.jclinit(); CustomItemData.jcell_PACKAGE }
CustomItemData.jsetstatic_PACKAGE <- function(jvalue) { CustomItemData.jclinit(); CustomItemData.jcell_PACKAGE <<- jvalue; invisible(jvalue) }

CustomItemData.jfields <- function(this) {
    invisible(NULL)
}
CustomItemData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    CustomItemData.jfields(this)
    invisible(this)
}
CustomItemData.jnew_0 <- function() { this <- JR.newObject(CustomItemData.jclass); CustomItemData.jinit_0(this); this }



