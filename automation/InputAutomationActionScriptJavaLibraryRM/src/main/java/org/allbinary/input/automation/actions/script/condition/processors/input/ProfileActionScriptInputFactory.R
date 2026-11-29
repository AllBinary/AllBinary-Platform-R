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
# package org.allbinary.input.automation.actions.script.condition.processors.input

ProfileActionScriptInputFactory.jclass <- JR.newClass("ProfileActionScriptInputFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
ProfileActionScriptInputFactory.jclinitDone <- FALSE
ProfileActionScriptInputFactory.jclinit <- function() {
    if (!ProfileActionScriptInputFactory.jclinitDone) {
        ProfileActionScriptInputFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ProfileActionScriptInputFactory.jfields <- function(this) {
    invisible(NULL)
}

ProfileActionScriptInputFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ProfileActionScriptInputFactory.jfields(this)
    invisible(this)
}
ProfileActionScriptInputFactory.jnew_0 <- function() { this <- JR.newObject(ProfileActionScriptInputFactory.jclass); ProfileActionScriptInputFactory.jinit_0(this); this }

ProfileActionScriptInputFactory.jm_getInstance_1 <- function(node) {
        profileActionScriptInputInterface <- NULL
        if (!is.null(DomSearchHelper.jm_getNodeNoThrow_2(KeyboardActionScriptInputData.jstatic_NAME(), JR.send(node, "jm_getChildNodes_0")))) {
            profileActionScriptInputInterface <- KeyboardActionScriptInput.jnew_1(node)
        } else if (!is.null(DomSearchHelper.jm_getNodeNoThrow_2(MouseActionScriptInputData.jstatic_NAME(), JR.send(node, "jm_getChildNodes_0")))) {
            profileActionScriptInputInterface <- MouseActionScriptInput.jnew_1(node)
        } else {
            JR.throw(Exception.jnew_1("No Such ActionScript Input"))
        }
        return(profileActionScriptInputInterface)
}



