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

CompositeGroup.jclass <- JR.newClass("CompositeGroup", function() JObject.jclass, function() list(),
    list(logUtil = NULL, groupInterface = NULL, list = NULL), FALSE)
CompositeGroup.jclinitDone <- FALSE
CompositeGroup.jclinit <- function() {
    if (!CompositeGroup.jclinitDone) {
        CompositeGroup.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CompositeGroup.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    this$list <- BasicArrayListD.jnew_0()
    invisible(NULL)
}

CompositeGroup.jinit_1 <- function(this, groupInterface) {
    JObject.jinit_0(this)
    CompositeGroup.jfields(this)
        this$groupInterface <- groupInterface
    invisible(this)
}
CompositeGroup.jnew_1 <- function(jp1) { this <- JR.newObject(CompositeGroup.jclass); CompositeGroup.jinit_1(this, jp1); this }

CompositeGroup.jvm_clear_0 <- function(this) {
        JR.send(this$list, "jm_clear_0")
}
JR.defineMethod(CompositeGroup.jclass, "jm_clear_0", CompositeGroup.jvm_clear_0)

CompositeGroup.jvm_add_1 <- function(this, groupInterface) {
        commonStrings <- CommonStrings.jm_getInstance_0()
        groupCommonFactory <- GroupCommonFactory.jm_getInstance_0()
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", JR.get(groupCommonFactory, "ADDING_LABEL"))
        JR.send(stringBuffer, "jm_append_1", JR.toString(groupInterface))
        JR.send(stringBuffer, "jm_append_1", JR.get(groupCommonFactory, "TO_LABEL"))
        JR.send(stringBuffer, "jm_append_1", JR.send(StringUtil.jm_getInstance_0(), "jm_toString_1", this$groupInterface))
        JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, JR.get(commonStrings, "ADD"))
        JR.send(this$list, "jm_add_1", groupInterface)
}
JR.defineMethod(CompositeGroup.jclass, "jm_add_1", CompositeGroup.jvm_add_1)

CompositeGroup.jvm_isInGroup_1 <- function(this, groupInterface) {
        if (JR.send(this$list, "jm_contains_1", groupInterface)) {
            return(TRUE)
        } else {
            return(FALSE)
        }
}
JR.defineMethod(CompositeGroup.jclass, "jm_isInGroup_1", CompositeGroup.jvm_isInGroup_1)

CompositeGroup.jvm_getGroup_0 <- function(this) {
        return(this$groupInterface)
}
JR.defineMethod(CompositeGroup.jclass, "jm_getGroup_0", CompositeGroup.jvm_getGroup_0)



