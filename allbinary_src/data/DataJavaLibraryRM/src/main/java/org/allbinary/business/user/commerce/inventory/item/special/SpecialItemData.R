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
# package org.allbinary.business.user.commerce.inventory.item.special

SpecialItemData.jclass <- JR.newClass("SpecialItemData", function() JObject.jclass, function() list(),
    list(), FALSE)
SpecialItemData.jcell_START_TIME <- NULL
SpecialItemData.jcell_END_TIME <- NULL
SpecialItemData.jclinitDone <- FALSE
SpecialItemData.jclinit <- function() {
    if (!SpecialItemData.jclinitDone) {
        SpecialItemData.jclinitDone <<- TRUE
        SpecialItemData.jcell_START_TIME <<- "SPECIALITEM_START_TIME"
        SpecialItemData.jcell_END_TIME <<- "SPECIALITEM_END_TIME"
    }
    invisible(NULL)
}
SpecialItemData.jstatic_START_TIME <- function() { SpecialItemData.jclinit(); SpecialItemData.jcell_START_TIME }
SpecialItemData.jsetstatic_START_TIME <- function(jvalue) { SpecialItemData.jclinit(); SpecialItemData.jcell_START_TIME <<- jvalue; invisible(jvalue) }
SpecialItemData.jstatic_END_TIME <- function() { SpecialItemData.jclinit(); SpecialItemData.jcell_END_TIME }
SpecialItemData.jsetstatic_END_TIME <- function(jvalue) { SpecialItemData.jclinit(); SpecialItemData.jcell_END_TIME <<- jvalue; invisible(jvalue) }

SpecialItemData.jfields <- function(this) {
    invisible(NULL)
}
SpecialItemData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    SpecialItemData.jfields(this)
    invisible(this)
}
SpecialItemData.jnew_0 <- function() { this <- JR.newObject(SpecialItemData.jclass); SpecialItemData.jinit_0(this); this }



