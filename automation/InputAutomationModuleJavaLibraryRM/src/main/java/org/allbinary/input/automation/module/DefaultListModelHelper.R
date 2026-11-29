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
# package org.allbinary.input.automation.module

DefaultListModelHelper.jclass <- JR.newClass("DefaultListModelHelper", function() JObject.jclass, function() list(),
    list(defaultListModel = NULL, vector = NULL), FALSE)
DefaultListModelHelper.jclinitDone <- FALSE
DefaultListModelHelper.jclinit <- function() {
    if (!DefaultListModelHelper.jclinitDone) {
        DefaultListModelHelper.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

DefaultListModelHelper.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

DefaultListModelHelper.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    DefaultListModelHelper.jfields(this)
        this$vector <- BasicArrayListD.jnew_0()
        this$defaultListModel <- DefaultListModel.jnew_0()
    invisible(this)
}
DefaultListModelHelper.jnew_0 <- function() { this <- JR.newObject(DefaultListModelHelper.jclass); DefaultListModelHelper.jinit_0(this); this }

DefaultListModelHelper.jvm_initDefaultModelList_0 <- function(this) {
        this$defaultListModel <- DefaultListModel.jnew_0()
        size <- JR.send(this$vector, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            moduleName <- JR.send(this$vector, "jm_get_1", index)
            JR.send(this$defaultListModel, "jm_addElement_1", moduleName)
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(DefaultListModelHelper.jclass, "jm_initDefaultModelList_0", DefaultListModelHelper.jvm_initDefaultModelList_0)

DefaultListModelHelper.jvm_getListModel_0 <- function(this) {
        return(this$defaultListModel)
}
JR.defineMethod(DefaultListModelHelper.jclass, "jm_getListModel_0", DefaultListModelHelper.jvm_getListModel_0)

DefaultListModelHelper.jvm_add_1 <- function(this, string) {
        JR.send(this$vector, "jm_add_1", string)
}
JR.defineMethod(DefaultListModelHelper.jclass, "jm_add_1", DefaultListModelHelper.jvm_add_1)

DefaultListModelHelper.jvm_remove_1 <- function(this, string) {
        JR.send(this$vector, "jm_remove_1", string)
}
JR.defineMethod(DefaultListModelHelper.jclass, "jm_remove_1", DefaultListModelHelper.jvm_remove_1)



