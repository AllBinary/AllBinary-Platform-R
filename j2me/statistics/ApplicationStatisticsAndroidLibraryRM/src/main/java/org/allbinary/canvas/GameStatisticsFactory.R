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
# package org.allbinary.canvas

#ActualPlatform
GameStatisticsFactory.jclass <- JR.newClass("GameStatisticsFactory", function() AndroidGameStatistics.jclass, function() list(),
    list(stringBuffer = NULL), FALSE)
GameStatisticsFactory.jcell_SINGLETON <- NULL
GameStatisticsFactory.jclinitDone <- FALSE
GameStatisticsFactory.jclinit <- function() {
    if (!GameStatisticsFactory.jclinitDone) {
        GameStatisticsFactory.jclinitDone <<- TRUE
        GameStatisticsFactory.jcell_SINGLETON <<- GameStatisticsFactory.jnew_0()
    }
    invisible(NULL)
}
GameStatisticsFactory.jstatic_SINGLETON <- function() { GameStatisticsFactory.jclinit(); GameStatisticsFactory.jcell_SINGLETON }
GameStatisticsFactory.jsetstatic_SINGLETON <- function(jvalue) { GameStatisticsFactory.jclinit(); GameStatisticsFactory.jcell_SINGLETON <<- jvalue; invisible(jvalue) }

GameStatisticsFactory.jfields <- function(this) {
    this$stringBuffer <- StringMaker.jnew_0()
    invisible(NULL)
}
GameStatisticsFactory.jinit_0 <- function(this) {
    AndroidGameStatistics.jinit_0(this)
    GameStatisticsFactory.jfields(this)
    invisible(this)
}
GameStatisticsFactory.jnew_0 <- function() { this <- JR.newObject(GameStatisticsFactory.jclass); GameStatisticsFactory.jinit_0(this); this }

GameStatisticsFactory.jm_getInstance_0 <- function() {
        return(GameStatisticsFactory.jstatic_SINGLETON())
}

GameStatisticsFactory.jvm_add_1 <- function(this, string) {
        if (JR.send(this$stringBuffer, "jm_length_0") > 12000) {
            JR.send(this$stringBuffer, "jm_delete_2", 0, JR.send(this$stringBuffer, "jm_length_0"))
            JR.send(this$stringBuffer, "jm_append_1", "Old Stats Cleared")
        }
        JR.send(this$stringBuffer, "jm_append_1", string)
}
JR.defineMethod(GameStatisticsFactory.jclass, "jm_add_1", GameStatisticsFactory.jvm_add_1)

GameStatisticsFactory.jvm_toString_0 <- function(this) {
        return(JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.sendSuper(GameStatisticsFactory.jclass, this, "jm_toString_0")), "jm_append_1", JR.toString(this$stringBuffer))))
}
JR.defineMethod(GameStatisticsFactory.jclass, "jm_toString_0", GameStatisticsFactory.jvm_toString_0)



