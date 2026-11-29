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
# package org.allbinary.logic.math

MathData.jclass <- JR.newClass("MathData", function() JObject.jclass, function() list(),
    list(EQUALS = NULL, PLUS = NULL, GREATER_THAN = NULL, MINUS = NULL, DIVIDE = NULL, MULTIPLY = NULL), FALSE)
MathData.jcell_instance <- NULL
MathData.jclinitDone <- FALSE
MathData.jclinit <- function() {
    if (!MathData.jclinitDone) {
        MathData.jclinitDone <<- TRUE
        MathData.jcell_instance <<- MathData.jnew_0()
    }
    invisible(NULL)
}
MathData.jstatic_instance <- function() { MathData.jclinit(); MathData.jcell_instance }
MathData.jsetstatic_instance <- function(jvalue) { MathData.jclinit(); MathData.jcell_instance <<- jvalue; invisible(jvalue) }

MathData.jfields <- function(this) {
    invisible(NULL)
    this$PLUS <- "+"
    this$GREATER_THAN <- ">"
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

MathData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    MathData.jfields(this)
        commonSeps <- CommonSeps.jm_getInstance_0()
        this$EQUALS <- JR.get(commonSeps, "EQUALS")
        this$MINUS <- JR.get(commonSeps, "DASH")
        this$DIVIDE <- JR.get(commonSeps, "FORWARD_SLASH")
        this$MULTIPLY <- JR.get(CommonPhoneStrings.jm_getInstance_0(), "STAR")
    invisible(this)
}
MathData.jnew_0 <- function() { this <- JR.newObject(MathData.jclass); MathData.jinit_0(this); this }

MathData.jm_getInstance_0 <- function() {
        return(MathData.jstatic_instance())
}



