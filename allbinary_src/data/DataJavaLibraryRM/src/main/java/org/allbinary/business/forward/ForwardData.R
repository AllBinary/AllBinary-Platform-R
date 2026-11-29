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
# package org.allbinary.business.forward

ForwardData.jclass <- JR.newClass("ForwardData", function() JObject.jclass, function() list(),
    list(PAGE = NULL, NAME = NULL, VALUE = NULL), FALSE)
ForwardData.jcell_instance <- NULL
ForwardData.jclinitDone <- FALSE
ForwardData.jclinit <- function() {
    if (!ForwardData.jclinitDone) {
        ForwardData.jclinitDone <<- TRUE
        ForwardData.jcell_instance <<- ForwardData.jnew_0()
    }
    invisible(NULL)
}
ForwardData.jstatic_instance <- function() { ForwardData.jclinit(); ForwardData.jcell_instance }
ForwardData.jsetstatic_instance <- function(jvalue) { ForwardData.jclinit(); ForwardData.jcell_instance <<- jvalue; invisible(jvalue) }

ForwardData.jfields <- function(this) {
    this$PAGE <- "FORWARD_PAGE"
    this$NAME <- "FORWARD_NAME"
    this$VALUE <- "FORWARD_VALUE"
    invisible(NULL)
}

ForwardData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ForwardData.jfields(this)
    invisible(this)
}
ForwardData.jnew_0 <- function() { this <- JR.newObject(ForwardData.jclass); ForwardData.jinit_0(this); this }

ForwardData.jm_getInstance_0 <- function() {
        return(ForwardData.jstatic_instance())
}



