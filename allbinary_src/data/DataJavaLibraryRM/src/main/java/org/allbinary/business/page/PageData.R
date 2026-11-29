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
# package org.allbinary.business.page

PageData.jclass <- JR.newClass("PageData", function() JObject.jclass, function() list(),
    list(NAME = NULL), FALSE)
PageData.jcell_instance <- NULL
PageData.jclinitDone <- FALSE
PageData.jclinit <- function() {
    if (!PageData.jclinitDone) {
        PageData.jclinitDone <<- TRUE
        PageData.jcell_instance <<- PageData.jnew_0()
    }
    invisible(NULL)
}
PageData.jstatic_instance <- function() { PageData.jclinit(); PageData.jcell_instance }
PageData.jsetstatic_instance <- function(jvalue) { PageData.jclinit(); PageData.jcell_instance <<- jvalue; invisible(jvalue) }

PageData.jfields <- function(this) {
    this$NAME <- "PAGE_NAME"
    invisible(NULL)
}

PageData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    PageData.jfields(this)
    invisible(this)
}
PageData.jnew_0 <- function() { this <- JR.newObject(PageData.jclass); PageData.jinit_0(this); this }

PageData.jm_getInstance_0 <- function() {
        return(PageData.jstatic_instance())
}



