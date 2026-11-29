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

Table.jclass <- JR.newClass("Table", function() JObject.jclass, function() list(TableInterface.jclass),
    list(commonStrings = NULL), FALSE)
Table.jclinitDone <- FALSE
Table.jclinit <- function() {
    if (!Table.jclinitDone) {
        Table.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

Table.jfields <- function(this) {
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
}
Table.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    Table.jfields(this)
    invisible(this)
}
Table.jnew_0 <- function() { this <- JR.newObject(Table.jclass); Table.jinit_0(this); this }

Table.jvm_drop_0 <- function(this) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(Table.jclass, "jm_drop_0", Table.jvm_drop_0)

Table.jvm_create_0 <- function(this) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(Table.jclass, "jm_create_0", Table.jvm_create_0)

Table.jvm_restore_0 <- function(this) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(Table.jclass, "jm_restore_0", Table.jvm_restore_0)

Table.jvm_backup_0 <- function(this) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(Table.jclass, "jm_backup_0", Table.jvm_backup_0)

Table.jvm_insert_0 <- function(this) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(Table.jclass, "jm_insert_0", Table.jvm_insert_0)

Table.jvm_delete_0 <- function(this) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(Table.jclass, "jm_delete_0", Table.jvm_delete_0)

Table.jvm_update_0 <- function(this) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(Table.jclass, "jm_update_0", Table.jvm_update_0)



