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
# package org.allbinary.logic.java.bool

BooleanFactory.jclass <- JR.newClass("BooleanFactory", function() JObject.jclass, function() list(),
    list(TRUE_ = NULL, FALSE_ = NULL, TRUE_STRING = NULL, FALSE_STRING = NULL, YES = NULL, NO = NULL), FALSE)
BooleanFactory.jcell_instance <- NULL
BooleanFactory.jclinitDone <- FALSE
BooleanFactory.jclinit <- function() {
    if (!BooleanFactory.jclinitDone) {
        BooleanFactory.jclinitDone <<- TRUE
        BooleanFactory.jcell_instance <<- BooleanFactory.jnew_0()
    }
    invisible(NULL)
}
BooleanFactory.jstatic_instance <- function() { BooleanFactory.jclinit(); BooleanFactory.jcell_instance }
BooleanFactory.jsetstatic_instance <- function(jvalue) { BooleanFactory.jclinit(); BooleanFactory.jcell_instance <<- jvalue; invisible(jvalue) }

BooleanFactory.jfields <- function(this) {
    this$TRUE_ <- TRUE
    this$FALSE_ <- FALSE
    this$TRUE_STRING <- JR.toString(this$TRUE_)
    this$FALSE_STRING <- JR.toString(this$FALSE_)
    this$YES <- "yes"
    this$NO <- "no"
    invisible(NULL)
}
BooleanFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    BooleanFactory.jfields(this)
    invisible(this)
}
BooleanFactory.jnew_0 <- function() { this <- JR.newObject(BooleanFactory.jclass); BooleanFactory.jinit_0(this); this }

BooleanFactory.jm_getInstance_0 <- function() {
        return(BooleanFactory.jstatic_instance())
}

BooleanFactory.jvm_toStringb_1 <- function(this, bool) {
        if (bool) {
            return(this$TRUE_STRING)
        } else {
            return(this$FALSE_STRING)
        }
}
JR.defineMethod(BooleanFactory.jclass, "jm_toStringb_1", BooleanFactory.jvm_toStringb_1)



