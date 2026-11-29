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

OutputTypeData.jclass <- JR.newClass("OutputTypeData", function() JObject.jclass, function() list(),
    list(NAME = NULL), FALSE)
OutputTypeData.jcell_instance <- NULL
OutputTypeData.jclinitDone <- FALSE
OutputTypeData.jclinit <- function() {
    if (!OutputTypeData.jclinitDone) {
        OutputTypeData.jclinitDone <<- TRUE
        OutputTypeData.jcell_instance <<- OutputTypeData.jnew_0()
    }
    invisible(NULL)
}
OutputTypeData.jstatic_instance <- function() { OutputTypeData.jclinit(); OutputTypeData.jcell_instance }
OutputTypeData.jsetstatic_instance <- function(jvalue) { OutputTypeData.jclinit(); OutputTypeData.jcell_instance <<- jvalue; invisible(jvalue) }

OutputTypeData.jfields <- function(this) {
    this$NAME <- "OUTPUT_TYPE_NAME"
    invisible(NULL)
}

OutputTypeData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    OutputTypeData.jfields(this)
    invisible(this)
}
OutputTypeData.jnew_0 <- function() { this <- JR.newObject(OutputTypeData.jclass); OutputTypeData.jinit_0(this); this }

OutputTypeData.jm_getInstance_0 <- function() {
        return(OutputTypeData.jstatic_instance())
}



