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

ProfileActionScriptConditionFactory.jclass <- JR.newClass("ProfileActionScriptConditionFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
ProfileActionScriptConditionFactory.jclinitDone <- FALSE
ProfileActionScriptConditionFactory.jclinit <- function() {
    if (!ProfileActionScriptConditionFactory.jclinitDone) {
        ProfileActionScriptConditionFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ProfileActionScriptConditionFactory.jfields <- function(this) {
    invisible(NULL)
}

ProfileActionScriptConditionFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ProfileActionScriptConditionFactory.jfields(this)
    invisible(this)
}
ProfileActionScriptConditionFactory.jnew_0 <- function() { this <- JR.newObject(ProfileActionScriptConditionFactory.jclass); ProfileActionScriptConditionFactory.jinit_0(this); this }

ProfileActionScriptConditionFactory.jm_getInstance_1 <- function(node) {
        profileActionScriptConditionInterface <- NULL
        if (!is.null(DomSearchHelper.jm_getNodeNoThrow_2(ColorAtActionScriptConditionData.jstatic_NAME(), JR.send(node, "jm_getChildNodes_0")))) {
            profileActionScriptConditionInterface <- ColorAtActionScriptCondition.jnew_1(node)
        } else if (!is.null(DomSearchHelper.jm_getNodeNoThrow_2(TimeIntervalActionScriptConditionData.jstatic_NAME(), JR.send(node, "jm_getChildNodes_0")))) {
            profileActionScriptConditionInterface <- TimeIntervalActionScriptCondition.jnew_1(node)
        } else if (!is.null(DomSearchHelper.jm_getNodeNoThrow_2(AlwaysActionScriptConditionData.jstatic_NAME(), JR.send(node, "jm_getChildNodes_0")))) {
            profileActionScriptConditionInterface <- AlwaysActionScriptCondition.jnew_1(node)
        }
        return(profileActionScriptConditionInterface)
}



