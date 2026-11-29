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
# package org.allbinary.string

CommonLabels.jclass <- JR.newClass("CommonLabels", function() JObject.jclass, function() list(),
    list(WIDTH_LABEL = NULL, HEIGHT_LABEL = NULL, END_LABEL = NULL, TOTAL_LABEL = NULL, INDEX_LABEL = NULL, START_LABEL = NULL, COMMAND_LABEL = NULL, NAME_LABEL = NULL, START = NULL, ELAPSED = NULL, CURRENT = NULL, NEXT = NULL, ITEM_LABEL = NULL, RESULT_ = NULL, COLON_SEP = NULL), FALSE)
CommonLabels.jcell_instance <- NULL
CommonLabels.jclinitDone <- FALSE
CommonLabels.jclinit <- function() {
    if (!CommonLabels.jclinitDone) {
        CommonLabels.jclinitDone <<- TRUE
        CommonLabels.jcell_instance <<- CommonLabels.jnew_0()
    }
    invisible(NULL)
}
CommonLabels.jstatic_instance <- function() { CommonLabels.jclinit(); CommonLabels.jcell_instance }
CommonLabels.jsetstatic_instance <- function(jvalue) { CommonLabels.jclinit(); CommonLabels.jcell_instance <<- jvalue; invisible(jvalue) }

CommonLabels.jfields <- function(this) {
    this$WIDTH_LABEL <- " Width: "
    this$HEIGHT_LABEL <- " Height: "
    this$END_LABEL <- "End: "
    this$TOTAL_LABEL <- "Total: "
    this$INDEX_LABEL <- "index: "
    this$START_LABEL <- "Start: "
    this$COMMAND_LABEL <- "Command: "
    this$NAME_LABEL <- "Name: "
    this$START <- this$START_LABEL
    this$ELAPSED <- " Elapsed: "
    this$CURRENT <- " Current: "
    this$NEXT <- "Next"
    this$ITEM_LABEL <- "Item: "
    this$RESULT_ <- "Result: "
    this$COLON_SEP <- ": "
    invisible(NULL)
}
CommonLabels.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    CommonLabels.jfields(this)
    invisible(this)
}
CommonLabels.jnew_0 <- function() { this <- JR.newObject(CommonLabels.jclass); CommonLabels.jinit_0(this); this }

CommonLabels.jm_getInstance_0 <- function() {
        return(CommonLabels.jstatic_instance())
}



