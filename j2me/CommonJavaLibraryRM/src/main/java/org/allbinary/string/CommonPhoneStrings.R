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

CommonPhoneStrings.jclass <- JR.newClass("CommonPhoneStrings", function() JObject.jclass, function() list(),
    list(UP = NULL, DOWN = NULL, LEFT = NULL, RIGHT = NULL, ZERO = NULL, ONE = NULL, TWO = NULL, THREE = NULL, FOUR = NULL, FIVE = NULL, SIX = NULL, SEVEN = NULL, EIGHT = NULL, NINE = NULL, POUND = NULL, STAR = NULL, FIRE = NULL), FALSE)
CommonPhoneStrings.jcell_instance <- NULL
CommonPhoneStrings.jclinitDone <- FALSE
CommonPhoneStrings.jclinit <- function() {
    if (!CommonPhoneStrings.jclinitDone) {
        CommonPhoneStrings.jclinitDone <<- TRUE
        CommonPhoneStrings.jcell_instance <<- CommonPhoneStrings.jnew_0()
    }
    invisible(NULL)
}
CommonPhoneStrings.jstatic_instance <- function() { CommonPhoneStrings.jclinit(); CommonPhoneStrings.jcell_instance }
CommonPhoneStrings.jsetstatic_instance <- function(jvalue) { CommonPhoneStrings.jclinit(); CommonPhoneStrings.jcell_instance <<- jvalue; invisible(jvalue) }

CommonPhoneStrings.jfields <- function(this) {
    this$UP <- "UP"
    this$DOWN <- "DOWN"
    this$LEFT <- "LEFT"
    this$RIGHT <- "RIGHT"
    this$ZERO <- "0"
    this$ONE <- "1"
    this$TWO <- "2"
    this$THREE <- "3"
    this$FOUR <- "4"
    this$FIVE <- "5"
    this$SIX <- "6"
    this$SEVEN <- "7"
    this$EIGHT <- "8"
    this$NINE <- "9"
    this$POUND <- "#"
    this$STAR <- "*"
    this$FIRE <- "FIRE"
    invisible(NULL)
}
CommonPhoneStrings.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    CommonPhoneStrings.jfields(this)
    invisible(this)
}
CommonPhoneStrings.jnew_0 <- function() { this <- JR.newObject(CommonPhoneStrings.jclass); CommonPhoneStrings.jinit_0(this); this }

CommonPhoneStrings.jm_getInstance_0 <- function() {
        return(CommonPhoneStrings.jstatic_instance())
}



