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

GroupFactory.jclass <- JR.newClass("GroupFactory", function() JObject.jclass, function() list(),
    list(logUtil = NULL, NULL_GROUP_ARRAY = NULL, list = NULL, index = 0), FALSE)
GroupFactory.jcell_instance <- NULL
GroupFactory.jclinitDone <- FALSE
GroupFactory.jclinit <- function() {
    if (!GroupFactory.jclinitDone) {
        GroupFactory.jclinitDone <<- TRUE
        GroupFactory.jcell_instance <<- GroupFactory.jnew_0()
    }
    invisible(NULL)
}
GroupFactory.jstatic_instance <- function() { GroupFactory.jclinit(); GroupFactory.jcell_instance }
GroupFactory.jsetstatic_instance <- function(jvalue) { GroupFactory.jclinit(); GroupFactory.jcell_instance <<- jvalue; invisible(jvalue) }

GroupFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$NULL_GROUP_ARRAY <- JR.newArray(NULL, 0)
    this$list <- BasicArrayListD.jnew_0()
    this$index <- 0
    invisible(NULL)
}
GroupFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    GroupFactory.jfields(this)
    invisible(this)
}
GroupFactory.jnew_0 <- function() { this <- JR.newObject(GroupFactory.jclass); GroupFactory.jinit_0(this); this }

GroupFactory.jm_getInstance_0 <- function() {
        return(GroupFactory.jstatic_instance())
}

GroupFactory.jvm_getNextGroup_0 <- function(this) {
        group <- JR.aget(JR.get(this$list, "objectArray"), this$index)
        this$index <- JR.i32(this$index + 1)
        return(group)
}
JR.defineMethod(GroupFactory.jclass, "jm_getNextGroup_0", GroupFactory.jvm_getNextGroup_0)

GroupFactory.jvm_getNextGroupByName_1 <- function(this, name) {
        group <- JR.send(this, "jm_getNextGroup_0")
        JR.send(group, "jm_setName_1", name)
        return(group)
}
JR.defineMethod(GroupFactory.jclass, "jm_getNextGroupByName_1", GroupFactory.jvm_getNextGroupByName_1)

GroupFactory.jvm_init_2 <- function(this, groups, nameArray) {
        stringMaker <- StringMaker.jnew_0()
        stringUtil <- StringUtil.jm_getInstance_0()
        TEAM <- "Team "
        JR.send(this$list, "jm_clear_0")
        this$index <- 0
        size <- JR.send(this$list, "jm_size_0")
        name <- NULL
        while (size < groups) {
            name <- JR.get(stringUtil, "EMPTY_STRING")
            if (size < JR.alength(nameArray)) {
                name <- JR.aget(nameArray, size)
            } else {
                JR.send(stringMaker, "jm_delete_2", 0, JR.send(stringMaker, "jm_length_0"))
                name <- JR.toString(JR.send(JR.send(stringMaker, "jm_append_1", TEAM), "jm_appendint_1", size))
            }
            JR.send(this$list, "jm_add_1", Group.jnew_2(name, JR.i16((JR.i32(size + 3)))))
            size <- JR.i32(size + 1)
        }
}
JR.defineMethod(GroupFactory.jclass, "jm_init_2", GroupFactory.jvm_init_2)



