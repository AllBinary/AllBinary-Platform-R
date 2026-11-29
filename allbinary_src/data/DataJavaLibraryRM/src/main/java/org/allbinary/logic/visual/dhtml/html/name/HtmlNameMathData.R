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
# package org.allbinary.logic.visual.dhtml.html.name

HtmlNameMathData.jclass <- JR.newClass("HtmlNameMathData", function() JObject.jclass, function() list(),
    list(EQUALS = NULL, PLUS = NULL, MINUS = NULL, DIVIDE = NULL, MULTIPLY = NULL), FALSE)
HtmlNameMathData.jcell_instance <- NULL
HtmlNameMathData.jclinitDone <- FALSE
HtmlNameMathData.jclinit <- function() {
    if (!HtmlNameMathData.jclinitDone) {
        HtmlNameMathData.jclinitDone <<- TRUE
        HtmlNameMathData.jcell_instance <<- HtmlNameMathData.jnew_0()
    }
    invisible(NULL)
}
HtmlNameMathData.jstatic_instance <- function() { HtmlNameMathData.jclinit(); HtmlNameMathData.jcell_instance }
HtmlNameMathData.jsetstatic_instance <- function(jvalue) { HtmlNameMathData.jclinit(); HtmlNameMathData.jcell_instance <<- jvalue; invisible(jvalue) }

HtmlNameMathData.jfields <- function(this) {
    this$EQUALS <- "_EQUALS_"
    this$PLUS <- "_PLUS_"
    this$MINUS <- "_MINUS_"
    this$DIVIDE <- "_DIVIDE_"
    this$MULTIPLY <- "_MULTIPLY_"
    invisible(NULL)
}

HtmlNameMathData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    HtmlNameMathData.jfields(this)
    invisible(this)
}
HtmlNameMathData.jnew_0 <- function() { this <- JR.newObject(HtmlNameMathData.jclass); HtmlNameMathData.jinit_0(this); this }

HtmlNameMathData.jm_getInstance_0 <- function() {
        return(HtmlNameMathData.jstatic_instance())
}



