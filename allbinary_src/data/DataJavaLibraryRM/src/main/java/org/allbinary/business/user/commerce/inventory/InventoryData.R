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
# package org.allbinary.business.user.commerce.inventory

InventoryData.jclass <- JR.newClass("InventoryData", function() JObject.jclass, function() list(),
    list(), FALSE)
InventoryData.jcell_INVENTORY <- NULL
InventoryData.jclinitDone <- FALSE
InventoryData.jclinit <- function() {
    if (!InventoryData.jclinitDone) {
        InventoryData.jclinitDone <<- TRUE
        InventoryData.jcell_INVENTORY <<- "INVENTORY"
    }
    invisible(NULL)
}
InventoryData.jstatic_INVENTORY <- function() { InventoryData.jclinit(); InventoryData.jcell_INVENTORY }
InventoryData.jsetstatic_INVENTORY <- function(jvalue) { InventoryData.jclinit(); InventoryData.jcell_INVENTORY <<- jvalue; invisible(jvalue) }

InventoryData.jfields <- function(this) {
    invisible(NULL)
}
InventoryData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    InventoryData.jfields(this)
    invisible(this)
}
InventoryData.jnew_0 <- function() { this <- JR.newObject(InventoryData.jclass); InventoryData.jinit_0(this); this }



