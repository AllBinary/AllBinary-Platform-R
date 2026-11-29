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
# package org.allbinary.direction

DirectionFactory.jclass <- JR.newClass("DirectionFactory", function() JObject.jclass, function() list(),
    list(NAME = NULL, LEFT = NULL, RIGHT = NULL, DOWN = NULL, UP = NULL, UP_LEFT = NULL, UP_RIGHT = NULL, DOWN_LEFT = NULL, DOWN_RIGHT = NULL, NOT_BORDERED_WITH = NULL, NO_DIRECTION = NULL, TOP = NULL, BOTTOM = NULL, ALL_DIRECTION = NULL), FALSE)
DirectionFactory.jcell_instance <- NULL
DirectionFactory.jclinitDone <- FALSE
DirectionFactory.jclinit <- function() {
    if (!DirectionFactory.jclinitDone) {
        DirectionFactory.jclinitDone <<- TRUE
        DirectionFactory.jcell_instance <<- DirectionFactory.jnew_0()
    }
    invisible(NULL)
}
DirectionFactory.jstatic_instance <- function() { DirectionFactory.jclinit(); DirectionFactory.jcell_instance }
DirectionFactory.jsetstatic_instance <- function(jvalue) { DirectionFactory.jclinit(); DirectionFactory.jcell_instance <<- jvalue; invisible(jvalue) }

DirectionFactory.jfields <- function(this) {
    this$NAME <- "DIRECTION"
    this$LEFT <- Direction.jnew_4(JR.get(CommonPhoneStrings.jm_getInstance_0(), "LEFT"), "WEST", 0, 1)
    this$RIGHT <- Direction.jnew_4(JR.get(CommonPhoneStrings.jm_getInstance_0(), "RIGHT"), "EAST", 1, 0)
    this$DOWN <- Direction.jnew_4(JR.get(CommonPhoneStrings.jm_getInstance_0(), "DOWN"), "SOUTH", 2, 0)
    this$UP <- Direction.jnew_4(JR.get(CommonPhoneStrings.jm_getInstance_0(), "UP"), "NORTH", 3, 0)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    this$NOT_BORDERED_WITH <- Direction.jnew_4("NOT_BORDERED_WITH", "NOT_BORDERED_WITH", 8, 0)
    this$NO_DIRECTION <- Direction.jnew_4("NO_DIRECTION", "NO_DIRECTION", 9, 0)
    this$TOP <- Direction.jnew_4("TOP", "TOP", 10, 0)
    this$BOTTOM <- Direction.jnew_4("BOTTOM", "BOTTOM", 11, 0)
    this$ALL_DIRECTION <- Direction.jnew_4("ALL_DIRECTION", "ALL_DIRECTION", 12, 0)
    invisible(NULL)
}

DirectionFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    DirectionFactory.jfields(this)
        stringBuffer <- StringMaker.jnew_0()
        commonSeps <- CommonSeps.jm_getInstance_0()
        this$UP_LEFT <- Direction.jnew_4("UP LEFT", JR.toString(JR.send(JR.send(JR.send(stringBuffer, "jm_append_1", JR.send(this$UP, "jm_getOtherName_0")), "jm_append_1", JR.get(commonSeps, "SPACE")), "jm_append_1", JR.send(this$LEFT, "jm_getOtherName_0"))), 4, 0)
        JR.send(stringBuffer, "jm_delete_2", 0, JR.send(stringBuffer, "jm_length_0"))
        this$UP_RIGHT <- Direction.jnew_4("UP RIGHT", JR.toString(JR.send(JR.send(JR.send(stringBuffer, "jm_append_1", JR.send(this$UP, "jm_getOtherName_0")), "jm_append_1", JR.get(commonSeps, "SPACE")), "jm_append_1", JR.send(this$RIGHT, "jm_getOtherName_0"))), 5, 0)
        JR.send(stringBuffer, "jm_delete_2", 0, JR.send(stringBuffer, "jm_length_0"))
        this$DOWN_LEFT <- Direction.jnew_4("DOWN LEFT", JR.toString(JR.send(JR.send(JR.send(stringBuffer, "jm_append_1", JR.send(this$DOWN, "jm_getOtherName_0")), "jm_append_1", JR.get(commonSeps, "SPACE")), "jm_append_1", JR.send(this$LEFT, "jm_getOtherName_0"))), 6, 0)
        JR.send(stringBuffer, "jm_delete_2", 0, JR.send(stringBuffer, "jm_length_0"))
        this$DOWN_RIGHT <- Direction.jnew_4("DOWN RIGHT", JR.toString(JR.send(JR.send(JR.send(stringBuffer, "jm_append_1", JR.send(this$DOWN, "jm_getOtherName_0")), "jm_append_1", JR.get(commonSeps, "SPACE")), "jm_append_1", JR.send(this$RIGHT, "jm_getOtherName_0"))), 7, 0)
    invisible(this)
}
DirectionFactory.jnew_0 <- function() { this <- JR.newObject(DirectionFactory.jclass); DirectionFactory.jinit_0(this); this }

DirectionFactory.jm_getInstance_0 <- function() {
        return(DirectionFactory.jstatic_instance())
}



