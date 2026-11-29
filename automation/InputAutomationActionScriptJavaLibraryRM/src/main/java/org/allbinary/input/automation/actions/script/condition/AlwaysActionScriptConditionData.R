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

AlwaysActionScriptConditionData.jclass <- JR.newClass("AlwaysActionScriptConditionData", function() JObject.jclass, function() list(),
    list(), FALSE)
AlwaysActionScriptConditionData.jcell_NAME <- NULL
AlwaysActionScriptConditionData.jcell_IS_ON <- NULL
AlwaysActionScriptConditionData.jclinitDone <- FALSE
AlwaysActionScriptConditionData.jclinit <- function() {
    if (!AlwaysActionScriptConditionData.jclinitDone) {
        AlwaysActionScriptConditionData.jclinitDone <<- TRUE
        AlwaysActionScriptConditionData.jcell_NAME <<- "ALWAYS_ACTION_CONDITION_NAME"
        AlwaysActionScriptConditionData.jcell_IS_ON <<- "ALWAYS_ACTION_CONDITION_IS_ON"
    }
    invisible(NULL)
}
AlwaysActionScriptConditionData.jstatic_NAME <- function() { AlwaysActionScriptConditionData.jclinit(); AlwaysActionScriptConditionData.jcell_NAME }
AlwaysActionScriptConditionData.jsetstatic_NAME <- function(jvalue) { AlwaysActionScriptConditionData.jclinit(); AlwaysActionScriptConditionData.jcell_NAME <<- jvalue; invisible(jvalue) }
AlwaysActionScriptConditionData.jstatic_IS_ON <- function() { AlwaysActionScriptConditionData.jclinit(); AlwaysActionScriptConditionData.jcell_IS_ON }
AlwaysActionScriptConditionData.jsetstatic_IS_ON <- function(jvalue) { AlwaysActionScriptConditionData.jclinit(); AlwaysActionScriptConditionData.jcell_IS_ON <<- jvalue; invisible(jvalue) }

AlwaysActionScriptConditionData.jfields <- function(this) {
    invisible(NULL)
}

AlwaysActionScriptConditionData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AlwaysActionScriptConditionData.jfields(this)
    invisible(this)
}
AlwaysActionScriptConditionData.jnew_0 <- function() { this <- JR.newObject(AlwaysActionScriptConditionData.jclass); AlwaysActionScriptConditionData.jinit_0(this); this }



