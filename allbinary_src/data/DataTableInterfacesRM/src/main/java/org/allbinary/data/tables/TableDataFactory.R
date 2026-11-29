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
# package org.allbinary.data.tables

TableDataFactory.jclass <- JR.newClass("TableDataFactory", function() JObject.jclass, function() list(),
    list(INTEGER_MAX_VALUE_STRING = NULL, ZERO_STRING = NULL), FALSE)
TableDataFactory.jcell_instance <- NULL
TableDataFactory.jclinitDone <- FALSE
TableDataFactory.jclinit <- function() {
    if (!TableDataFactory.jclinitDone) {
        TableDataFactory.jclinitDone <<- TRUE
        TableDataFactory.jcell_instance <<- TableDataFactory.jnew_0()
    }
    invisible(NULL)
}
TableDataFactory.jstatic_instance <- function() { TableDataFactory.jclinit(); TableDataFactory.jcell_instance }
TableDataFactory.jsetstatic_instance <- function(jvalue) { TableDataFactory.jclinit(); TableDataFactory.jcell_instance <<- jvalue; invisible(jvalue) }

TableDataFactory.jfields <- function(this) {
    this$INTEGER_MAX_VALUE_STRING <- JR.str(Integer.jstatic_MAX_VALUE())
    this$ZERO_STRING <- JR.get(CommonPhoneStrings.jm_getInstance_0(), "ZERO")
    invisible(NULL)
}
TableDataFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    TableDataFactory.jfields(this)
    invisible(this)
}
TableDataFactory.jnew_0 <- function() { this <- JR.newObject(TableDataFactory.jclass); TableDataFactory.jinit_0(this); this }

TableDataFactory.jm_getInstance_0 <- function() {
        return(TableDataFactory.jstatic_instance())
}



