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

BasicTable.jclass <- JR.newClass("BasicTable", function() JObject.jclass, function() list(BasicTableInterface.jclass),
    list(commonStrings = NULL), FALSE)
BasicTable.jclinitDone <- FALSE
BasicTable.jclinit <- function() {
    if (!BasicTable.jclinitDone) {
        BasicTable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BasicTable.jfields <- function(this) {
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
}
BasicTable.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    BasicTable.jfields(this)
    invisible(this)
}
BasicTable.jnew_0 <- function() { this <- JR.newObject(BasicTable.jclass); BasicTable.jinit_0(this); this }

BasicTable.jvm_drop_0 <- function(this) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(BasicTable.jclass, "jm_drop_0", BasicTable.jvm_drop_0)

BasicTable.jvm_create_0 <- function(this) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(BasicTable.jclass, "jm_create_0", BasicTable.jvm_create_0)

BasicTable.jvm_restore_0 <- function(this) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(BasicTable.jclass, "jm_restore_0", BasicTable.jvm_restore_0)

BasicTable.jvm_backup_0 <- function(this) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(BasicTable.jclass, "jm_backup_0", BasicTable.jvm_backup_0)



