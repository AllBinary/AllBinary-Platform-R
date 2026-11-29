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

Group.jclass <- JR.newClass("Group", function() JObject.jclass, function() list(GroupInterface.jclass),
    list(name = NULL, teamId = 0, string = NULL), FALSE)
Group.jclinitDone <- FALSE
Group.jclinit <- function() {
    if (!Group.jclinitDone) {
        Group.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

Group.jfields <- function(this) {
    this$name <- JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")
    invisible(NULL)
    this$string <- JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")
    invisible(NULL)
}

Group.jinit_2 <- function(this, teamName, teamId) {
    JObject.jinit_0(this)
    Group.jfields(this)
        this$teamId <- teamId
        JR.send(this, "jm_setName_1", teamName)
    invisible(this)
}
Group.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(Group.jclass); Group.jinit_2(this, jp1, jp2); this }

Group.jvm_getGroupName_0 <- function(this) {
        return(this$name)
}
JR.defineMethod(Group.jclass, "jm_getGroupName_0", Group.jvm_getGroupName_0)

Group.jvm_setName_1 <- function(this, name) {
        this$name <- name
        groupCommonFactory <- GroupCommonFactory.jm_getInstance_0()
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", JR.get(groupCommonFactory, "GROUP_NAME_LABEL"))
        JR.send(stringBuffer, "jm_append_1", this$name)
        JR.send(stringBuffer, "jm_append_1", JR.get(groupCommonFactory, "ID_LABEL"))
        JR.send(stringBuffer, "jm_appendshort_1", this$teamId)
        this$string <- JR.toString(stringBuffer)
}
JR.defineMethod(Group.jclass, "jm_setName_1", Group.jvm_setName_1)

Group.jvm_getGroupId_0 <- function(this) {
        return(this$teamId)
}
JR.defineMethod(Group.jclass, "jm_getGroupId_0", Group.jvm_getGroupId_0)

Group.jvm_toString_0 <- function(this) {
        return(this$string)
}
JR.defineMethod(Group.jclass, "jm_toString_0", Group.jvm_toString_0)



