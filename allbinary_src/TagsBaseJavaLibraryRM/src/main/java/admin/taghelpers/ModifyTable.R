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
# package admin.taghelpers

ModifyTable.jclass <- JR.newClass("ModifyTable", function() JObject.jclass, function() list(ModifyTableInterface.jclass),
    list(commonStrings = NULL, tagStrings = NULL), FALSE)
ModifyTable.jclinitDone <- FALSE
ModifyTable.jclinit <- function() {
    if (!ModifyTable.jclinitDone) {
        ModifyTable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ModifyTable.jfields <- function(this) {
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$tagStrings <- TagStrings.jm_getInstance_0()
    invisible(NULL)
}
ModifyTable.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ModifyTable.jfields(this)
    invisible(this)
}
ModifyTable.jnew_0 <- function() { this <- JR.newObject(ModifyTable.jclass); ModifyTable.jinit_0(this); this }

ModifyTable.jvm_insert_0 <- function(this) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(ModifyTable.jclass, "jm_insert_0", ModifyTable.jvm_insert_0)

ModifyTable.jvm_delete_0 <- function(this) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(ModifyTable.jclass, "jm_delete_0", ModifyTable.jvm_delete_0)

ModifyTable.jvm_update_0 <- function(this) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(ModifyTable.jclass, "jm_update_0", ModifyTable.jvm_update_0)



