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
# package org.allbinary.business.user.commerce.inventory.item

ItemData.jclass <- JR.newClass("ItemData", function() JObject.jclass, function() list(),
    list(), FALSE)
ItemData.jcell_ITEM <- NULL
ItemData.jclinitDone <- FALSE
ItemData.jclinit <- function() {
    if (!ItemData.jclinitDone) {
        ItemData.jclinitDone <<- TRUE
        ItemData.jcell_ITEM <<- "ITEM"
    }
    invisible(NULL)
}
ItemData.jstatic_ITEM <- function() { ItemData.jclinit(); ItemData.jcell_ITEM }
ItemData.jsetstatic_ITEM <- function(jvalue) { ItemData.jclinit(); ItemData.jcell_ITEM <<- jvalue; invisible(jvalue) }

ItemData.jfields <- function(this) {
    invisible(NULL)
}
ItemData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ItemData.jfields(this)
    invisible(this)
}
ItemData.jnew_0 <- function() { this <- JR.newObject(ItemData.jclass); ItemData.jinit_0(this); this }



