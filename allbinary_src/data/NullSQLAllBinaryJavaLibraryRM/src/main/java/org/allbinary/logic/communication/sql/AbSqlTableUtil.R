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
# package org.allbinary.logic.communication.sql

AbSqlTableUtil.jclass <- JR.newClass("AbSqlTableUtil", function() JObject.jclass, function() list(),
    list(TABLE_LABEL = NULL, stringUtil = NULL, commonStrings = NULL, commonSeps = NULL, sqlStrings = NULL), FALSE)
AbSqlTableUtil.jcell_instance <- NULL
AbSqlTableUtil.jclinitDone <- FALSE
AbSqlTableUtil.jclinit <- function() {
    if (!AbSqlTableUtil.jclinitDone) {
        AbSqlTableUtil.jclinitDone <<- TRUE
        AbSqlTableUtil.jcell_instance <<- AbSqlTableUtil.jnew_0()
    }
    invisible(NULL)
}
AbSqlTableUtil.jstatic_instance <- function() { AbSqlTableUtil.jclinit(); AbSqlTableUtil.jcell_instance }
AbSqlTableUtil.jsetstatic_instance <- function(jvalue) { AbSqlTableUtil.jclinit(); AbSqlTableUtil.jcell_instance <<- jvalue; invisible(jvalue) }

AbSqlTableUtil.jfields <- function(this) {
    this$TABLE_LABEL <- "Table: "
    this$stringUtil <- StringUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$commonSeps <- CommonSeps.jm_getInstance_0()
    this$sqlStrings <- SqlStrings.jm_getInstance_0()
    invisible(NULL)
}
AbSqlTableUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AbSqlTableUtil.jfields(this)
    invisible(this)
}
AbSqlTableUtil.jnew_0 <- function() { this <- JR.newObject(AbSqlTableUtil.jclass); AbSqlTableUtil.jinit_0(this); this }

AbSqlTableUtil.jm_getInstance_0 <- function() {
        return(AbSqlTableUtil.jstatic_instance())
}

AbSqlTableUtil.jvm_backupTable_1 <- function(this, abSqlTable) {
        tableName <- JR.send(abSqlTable, "jm_getTableName_0")
        return(JR.concat(JR.str(JR.concat(JR.str(this$TABLE_LABEL), JR.str(tableName))), " Backup Failed"))
}
JR.defineMethod(AbSqlTableUtil.jclass, "jm_backupTable_1", AbSqlTableUtil.jvm_backupTable_1)

AbSqlTableUtil.jvm_restoreTable_2 <- function(this, abSqlTable, portion) {
        tableName <- JR.send(abSqlTable, "jm_getTableName_0")
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", this$TABLE_LABEL)
        JR.send(stringBuffer, "jm_append_1", tableName)
        JR.send(stringBuffer, "jm_append_1", " Restoration Failed")
        return(JR.toString(stringBuffer))
}
JR.defineMethod(AbSqlTableUtil.jclass, "jm_restoreTable_2", AbSqlTableUtil.jvm_restoreTable_2)



