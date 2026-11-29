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
# package org.allbinary.logic.io

InputTypeData.jclass <- JR.newClass("InputTypeData", function() JObject.jclass, function() list(),
    list(NAME = NULL), FALSE)
InputTypeData.jcell_instance <- NULL
InputTypeData.jclinitDone <- FALSE
InputTypeData.jclinit <- function() {
    if (!InputTypeData.jclinitDone) {
        InputTypeData.jclinitDone <<- TRUE
        InputTypeData.jcell_instance <<- InputTypeData.jnew_0()
    }
    invisible(NULL)
}
InputTypeData.jstatic_instance <- function() { InputTypeData.jclinit(); InputTypeData.jcell_instance }
InputTypeData.jsetstatic_instance <- function(jvalue) { InputTypeData.jclinit(); InputTypeData.jcell_instance <<- jvalue; invisible(jvalue) }

InputTypeData.jfields <- function(this) {
    this$NAME <- "INPUT_TYPE_NAME"
    invisible(NULL)
}

InputTypeData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    InputTypeData.jfields(this)
    invisible(this)
}
InputTypeData.jnew_0 <- function() { this <- JR.newObject(InputTypeData.jclass); InputTypeData.jinit_0(this); this }

InputTypeData.jm_getInstance_0 <- function() {
        return(InputTypeData.jstatic_instance())
}



