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

InputOutputTypeData.jclass <- JR.newClass("InputOutputTypeData", function() JObject.jclass, function() list(),
    list(NAME = NULL, FILE = NULL, RESPONSE = NULL, DB = NULL, JSP = NULL, JSP_FRAGMENT = NULL, PHP = NULL, ASP = NULL, PL = NULL, DEFAULT = NULL, DEFAULT_FRAGMENT = NULL), FALSE)
InputOutputTypeData.jcell_instance <- NULL
InputOutputTypeData.jclinitDone <- FALSE
InputOutputTypeData.jclinit <- function() {
    if (!InputOutputTypeData.jclinitDone) {
        InputOutputTypeData.jclinitDone <<- TRUE
        InputOutputTypeData.jcell_instance <<- InputOutputTypeData.jnew_0()
    }
    invisible(NULL)
}
InputOutputTypeData.jstatic_instance <- function() { InputOutputTypeData.jclinit(); InputOutputTypeData.jcell_instance }
InputOutputTypeData.jsetstatic_instance <- function(jvalue) { InputOutputTypeData.jclinit(); InputOutputTypeData.jcell_instance <<- jvalue; invisible(jvalue) }

InputOutputTypeData.jfields <- function(this) {
    this$NAME <- "INPUT_OUTPUT_TYPE_NAME"
    this$FILE <- "INPUT_OUTPUT_TYPE_FILE"
    this$RESPONSE <- "INPUT_OUTPUT_TYPE_RESPONSE"
    this$DB <- "INPUT_OUTPUT_TYPE_DB"
    this$JSP <- "jsp"
    this$JSP_FRAGMENT <- "jspf"
    this$PHP <- "php"
    this$ASP <- "asp"
    this$PL <- "pl"
    this$DEFAULT <- this$JSP
    this$DEFAULT_FRAGMENT <- this$JSP_FRAGMENT
    invisible(NULL)
}

InputOutputTypeData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    InputOutputTypeData.jfields(this)
    invisible(this)
}
InputOutputTypeData.jnew_0 <- function() { this <- JR.newObject(InputOutputTypeData.jclass); InputOutputTypeData.jinit_0(this); this }

InputOutputTypeData.jm_getInstance_0 <- function() {
        return(InputOutputTypeData.jstatic_instance())
}



