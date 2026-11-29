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
# package org.allbinary.game.identification

BasicGroupFactory.jclass <- JR.newClass("BasicGroupFactory", function() JObject.jclass, function() list(),
    list(NAME = NULL, NO_SUCH_GROUP = NULL, GOOD = NULL, ENEMY = NULL, ENEMY_ON_LEVEL = NULL, NONE = NULL, GOOD_ARRAY = NULL, ENEMY_ARRAY = NULL, ENEMY_ON_LEVEL_ARRAY = NULL, NONE_ARRAY = NULL), FALSE)
BasicGroupFactory.jcell_instance <- NULL
BasicGroupFactory.jclinitDone <- FALSE
BasicGroupFactory.jclinit <- function() {
    if (!BasicGroupFactory.jclinitDone) {
        BasicGroupFactory.jclinitDone <<- TRUE
        BasicGroupFactory.jcell_instance <<- JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT")
    }
    invisible(NULL)
}
BasicGroupFactory.jstatic_instance <- function() { BasicGroupFactory.jclinit(); BasicGroupFactory.jcell_instance }
BasicGroupFactory.jsetstatic_instance <- function(jvalue) { BasicGroupFactory.jclinit(); BasicGroupFactory.jcell_instance <<- jvalue; invisible(jvalue) }

BasicGroupFactory.jfields <- function(this) {
    this$NAME <- "GROUP_NAME"
    this$NO_SUCH_GROUP <- "No Such Group: "
    this$GOOD <- Group.jnew_2("Good Guys", JR.i16(0))
    this$ENEMY <- Group.jnew_2("Bad Guys", JR.i16(1))
    this$ENEMY_ON_LEVEL <- Group.jnew_2("Bad Guys on Level", JR.i16(2))
    this$NONE <- Group.jnew_2("Not On A Team", JR.i16(3))
    this$GOOD_ARRAY <- JR.arrayOf(list(), this$GOOD)
    this$ENEMY_ARRAY <- JR.arrayOf(list(), this$ENEMY)
    this$ENEMY_ON_LEVEL_ARRAY <- JR.arrayOf(list(), this$ENEMY, this$ENEMY_ON_LEVEL)
    this$NONE_ARRAY <- JR.arrayOf(list(), this$NONE)
    invisible(NULL)
}
BasicGroupFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    BasicGroupFactory.jfields(this)
    invisible(this)
}
BasicGroupFactory.jnew_0 <- function() { this <- JR.newObject(BasicGroupFactory.jclass); BasicGroupFactory.jinit_0(this); this }

BasicGroupFactory.jm_getInstance_0 <- function() {
        if (JR.same(BasicGroupFactory.jstatic_instance(), JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))) {
            BasicGroupFactory.jsetstatic_instance(BasicGroupFactory.jnew_0())
        }
        return(BasicGroupFactory.jstatic_instance())
}



