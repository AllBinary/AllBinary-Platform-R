# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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

GroupCommonFactory.jclass <- JR.newClass("GroupCommonFactory", function() JObject.jclass, function() list(),
    list(ID = NULL, GROUP_NAME_LABEL = NULL, ID_LABEL = NULL, ADDING_LABEL = NULL, TO_LABEL = NULL), FALSE)
GroupCommonFactory.jcell_instance <- NULL
GroupCommonFactory.jclinitDone <- FALSE
GroupCommonFactory.jclinit <- function() {
    if (!GroupCommonFactory.jclinitDone) {
        GroupCommonFactory.jclinitDone <<- TRUE
        GroupCommonFactory.jcell_instance <<- JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT")
    }
    invisible(NULL)
}
GroupCommonFactory.jstatic_instance <- function() { GroupCommonFactory.jclinit(); GroupCommonFactory.jcell_instance }
GroupCommonFactory.jsetstatic_instance <- function(jvalue) { GroupCommonFactory.jclinit(); GroupCommonFactory.jcell_instance <<- jvalue; invisible(jvalue) }

GroupCommonFactory.jfields <- function(this) {
    this$ID <- JR.send(SmallIntegerSingletonFactory.jm_getInstance_0(), "jm_getAt_1", 10)
    this$GROUP_NAME_LABEL <- "Group Name: "
    this$ID_LABEL <- " Id: "
    this$ADDING_LABEL <- "Adding: "
    this$TO_LABEL <- " to: "
    invisible(NULL)
}
GroupCommonFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    GroupCommonFactory.jfields(this)
    invisible(this)
}
GroupCommonFactory.jnew_0 <- function() { this <- JR.newObject(GroupCommonFactory.jclass); GroupCommonFactory.jinit_0(this); this }

GroupCommonFactory.jm_getInstance_0 <- function() {
        if (JR.same(GroupCommonFactory.jstatic_instance(), JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))) {
            GroupCommonFactory.jsetstatic_instance(GroupCommonFactory.jnew_0())
        }
        return(GroupCommonFactory.jstatic_instance())
}



