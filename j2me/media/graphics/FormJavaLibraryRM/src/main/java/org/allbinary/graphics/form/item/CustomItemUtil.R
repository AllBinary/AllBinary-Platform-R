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
# package org.allbinary.graphics.form.item

CustomItemUtil.jclass <- JR.newClass("CustomItemUtil", function() JObject.jclass, function() list(),
    list(CUSTOM_ITEM_ARRAY = NULL), FALSE)
CustomItemUtil.jcell_instance <- NULL
CustomItemUtil.jclinitDone <- FALSE
CustomItemUtil.jclinit <- function() {
    if (!CustomItemUtil.jclinitDone) {
        CustomItemUtil.jclinitDone <<- TRUE
        CustomItemUtil.jcell_instance <<- CustomItemUtil.jnew_0()
    }
    invisible(NULL)
}
CustomItemUtil.jstatic_instance <- function() { CustomItemUtil.jclinit(); CustomItemUtil.jcell_instance }
CustomItemUtil.jsetstatic_instance <- function(jvalue) { CustomItemUtil.jclinit(); CustomItemUtil.jcell_instance <<- jvalue; invisible(jvalue) }

CustomItemUtil.jfields <- function(this) {
    this$CUSTOM_ITEM_ARRAY <- JR.newArray(NULL, 0)
    invisible(NULL)
}
CustomItemUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    CustomItemUtil.jfields(this)
    invisible(this)
}
CustomItemUtil.jnew_0 <- function() { this <- JR.newObject(CustomItemUtil.jclass); CustomItemUtil.jinit_0(this); this }

CustomItemUtil.jm_getInstance_0 <- function() {
        return(CustomItemUtil.jstatic_instance())
}



