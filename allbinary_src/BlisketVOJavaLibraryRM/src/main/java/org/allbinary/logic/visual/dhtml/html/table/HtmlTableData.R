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
# package org.allbinary.logic.visual.dhtml.html.table

HtmlTableData.jclass <- JR.newClass("HtmlTableData", function() JObject.jclass, function() list(),
    list(LEFT = NULL, RIGHT = NULL, NONE = NULL, TOP = NULL, BOTTOM = NULL, TOPBOT = NULL, SIDES = NULL, ALL = NULL, BORDERED = NULL, BASIC = NULL, ROWS = NULL, FRAMES = NULL), FALSE)
HtmlTableData.jcell_instance <- NULL
HtmlTableData.jclinitDone <- FALSE
HtmlTableData.jclinit <- function() {
    if (!HtmlTableData.jclinitDone) {
        HtmlTableData.jclinitDone <<- TRUE
        HtmlTableData.jcell_instance <<- HtmlTableData.jnew_0()
    }
    invisible(NULL)
}
HtmlTableData.jstatic_instance <- function() { HtmlTableData.jclinit(); HtmlTableData.jcell_instance }
HtmlTableData.jsetstatic_instance <- function(jvalue) { HtmlTableData.jclinit(); HtmlTableData.jcell_instance <<- jvalue; invisible(jvalue) }

HtmlTableData.jfields <- function(this) {
    this$LEFT <- JR.get(CommonStrings.jm_getInstance_0(), "LEFT")
    this$RIGHT <- JR.get(CommonStrings.jm_getInstance_0(), "RIGHT")
    this$NONE <- "none"
    this$TOP <- "top"
    this$BOTTOM <- "bottom"
    this$TOPBOT <- "topbot"
    this$SIDES <- "sides"
    this$ALL <- "all"
    this$BORDERED <- "border"
    this$BASIC <- "basic"
    this$ROWS <- "rows"
    this$FRAMES <- JR.arrayOf(list(), this$NONE, this$TOP, this$BOTTOM, this$TOPBOT, this$SIDES, this$ALL, this$BORDERED)
    invisible(NULL)
}
HtmlTableData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    HtmlTableData.jfields(this)
    invisible(this)
}
HtmlTableData.jnew_0 <- function() { this <- JR.newObject(HtmlTableData.jclass); HtmlTableData.jinit_0(this); this }

HtmlTableData.jm_getInstance_0 <- function() {
        return(HtmlTableData.jstatic_instance())
}



