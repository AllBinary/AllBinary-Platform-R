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
# package org.allbinary.input.automation.actions.script.condition

TimeIntervalActionScriptConditionData.jclass <- JR.newClass("TimeIntervalActionScriptConditionData", function() JObject.jclass, function() list(),
    list(), FALSE)
TimeIntervalActionScriptConditionData.jcell_NAME <- NULL
TimeIntervalActionScriptConditionData.jcell_TIME <- NULL
TimeIntervalActionScriptConditionData.jclinitDone <- FALSE
TimeIntervalActionScriptConditionData.jclinit <- function() {
    if (!TimeIntervalActionScriptConditionData.jclinitDone) {
        TimeIntervalActionScriptConditionData.jclinitDone <<- TRUE
        TimeIntervalActionScriptConditionData.jcell_NAME <<- "TIME_INTERVAL_ACTION_CONDITION_NAME"
        TimeIntervalActionScriptConditionData.jcell_TIME <<- "TIME_INTERVAL_ACTION_CONDITION_TIME"
    }
    invisible(NULL)
}
TimeIntervalActionScriptConditionData.jstatic_NAME <- function() { TimeIntervalActionScriptConditionData.jclinit(); TimeIntervalActionScriptConditionData.jcell_NAME }
TimeIntervalActionScriptConditionData.jsetstatic_NAME <- function(jvalue) { TimeIntervalActionScriptConditionData.jclinit(); TimeIntervalActionScriptConditionData.jcell_NAME <<- jvalue; invisible(jvalue) }
TimeIntervalActionScriptConditionData.jstatic_TIME <- function() { TimeIntervalActionScriptConditionData.jclinit(); TimeIntervalActionScriptConditionData.jcell_TIME }
TimeIntervalActionScriptConditionData.jsetstatic_TIME <- function(jvalue) { TimeIntervalActionScriptConditionData.jclinit(); TimeIntervalActionScriptConditionData.jcell_TIME <<- jvalue; invisible(jvalue) }

TimeIntervalActionScriptConditionData.jfields <- function(this) {
    invisible(NULL)
}

TimeIntervalActionScriptConditionData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    TimeIntervalActionScriptConditionData.jfields(this)
    invisible(this)
}
TimeIntervalActionScriptConditionData.jnew_0 <- function() { this <- JR.newObject(TimeIntervalActionScriptConditionData.jclass); TimeIntervalActionScriptConditionData.jinit_0(this); this }



