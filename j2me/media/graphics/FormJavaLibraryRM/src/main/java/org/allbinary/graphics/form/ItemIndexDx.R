# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.graphics.form

ItemIndexDx.jclass <- JR.newClass("ItemIndexDx", function() JObject.jclass, function() list(),
    list(), FALSE)
ItemIndexDx.jcell_instance <- NULL
ItemIndexDx.jclinitDone <- FALSE
ItemIndexDx.jclinit <- function() {
    if (!ItemIndexDx.jclinitDone) {
        ItemIndexDx.jclinitDone <<- TRUE
        ItemIndexDx.jcell_instance <<- ItemIndexDx.jnew_0()
    }
    invisible(NULL)
}
ItemIndexDx.jstatic_instance <- function() { ItemIndexDx.jclinit(); ItemIndexDx.jcell_instance }
ItemIndexDx.jsetstatic_instance <- function(jvalue) { ItemIndexDx.jclinit(); ItemIndexDx.jcell_instance <<- jvalue; invisible(jvalue) }

ItemIndexDx.jfields <- function(this) {
    invisible(NULL)
}
ItemIndexDx.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ItemIndexDx.jfields(this)
    invisible(this)
}
ItemIndexDx.jnew_0 <- function() { this <- JR.newObject(ItemIndexDx.jclass); ItemIndexDx.jinit_0(this); this }

ItemIndexDx.jm_getInstance_0 <- function() {
        return(ItemIndexDx.jstatic_instance())
}

ItemIndexDx.jvm_getDx_4 <- function(this, index, item, dx, dy) {
        return(0)
}
JR.defineMethod(ItemIndexDx.jclass, "jm_getDx_4", ItemIndexDx.jvm_getDx_4)



