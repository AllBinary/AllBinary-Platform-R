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

ProfileActionScriptConditionInterface.jclass <- JR.newClass("ProfileActionScriptConditionInterface", function() NULL, function() list(ProfileActionScriptNodeInterface.jclass, CustomTreeNodeInterface.jclass, ProfileActionScriptItemInterface.jclass),
    list(), TRUE)
ProfileActionScriptConditionInterface.jclinitDone <- FALSE
ProfileActionScriptConditionInterface.jclinit <- function() {
    if (!ProfileActionScriptConditionInterface.jclinitDone) {
        ProfileActionScriptConditionInterface.jclinitDone <<- TRUE
    }
    invisible(NULL)
}
JR.declareMethod(ProfileActionScriptConditionInterface.jclass, "jm_addProcessor_1")
JR.declareMethod(ProfileActionScriptConditionInterface.jclass, "jm_removeProcessor_1")
JR.declareMethod(ProfileActionScriptConditionInterface.jclass, "jm_shouldProcess_1")



