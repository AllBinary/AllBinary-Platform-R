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
# package org.allbinary.data.tables.staticpages

StaticPagesEntity.jclass <- JR.newClass("StaticPagesEntity", function() AbSqlBean.jclass, function() list(StaticPagesEntityInterface.jclass),
    list(logUtil = NULL, basicItemData = NULL, TABLENAME = NULL), FALSE)
StaticPagesEntity.jclinitDone <- FALSE
StaticPagesEntity.jclinit <- function() {
    if (!StaticPagesEntity.jclinitDone) {
        StaticPagesEntity.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

StaticPagesEntity.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$basicItemData <- BasicItemData.jm_getInstance_0()
    this$TABLENAME <- "staticpages"
    invisible(NULL)
}

StaticPagesEntity.jinit_0 <- function(this) {
        AbSqlBean.jinit_1(this, StaticPagesDbInitInfo.jnew_0())
        StaticPagesEntity.jfields(this)
        JR.send(this, "jm_setTableName_1", this$TABLENAME)
    invisible(this)
}
StaticPagesEntity.jnew_0 <- function() { this <- JR.newObject(StaticPagesEntity.jclass); StaticPagesEntity.jinit_0(this); this }

StaticPagesEntity.jvm_insert_1 <- function(this, values) {
        jcaught1 <- tryCatch({
            JR.sendSuper(StaticPagesEntity.jclass, this, "jm_insert_1", values)
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "SUCCESS"), this, this$INSERT)
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "FAILURE"), this, this$INSERT, e)
            }
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(StaticPagesEntity.jclass, "jm_insert_1", StaticPagesEntity.jvm_insert_1)

StaticPagesEntity.jvm_getFile_2 <- function(this, store, keywords) {
        whereHashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        JR.send(whereHashMap, "jm_put_2", JR.get(StoreFrontData.jm_getInstance_0(), "NAME"), store)
        JR.send(whereHashMap, "jm_put_2", JR.get(this$basicItemData, "KEYWORDS"), keywords)
        file <- JR.sendSuper(StaticPagesEntity.jclass, this, "jm_getField_2", whereHashMap, SearchData.jstatic_PAGE())
        return(file)
}
JR.defineMethod(StaticPagesEntity.jclass, "jm_getFile_2", StaticPagesEntity.jvm_getFile_2)

StaticPagesEntity.jvm_delete_1 <- function(this, keywords) {
        JR.sendSuper(StaticPagesEntity.jclass, this, "jm_deleteWhere_2", JR.get(this$basicItemData, "KEYWORDS"), keywords)
}
JR.defineMethod(StaticPagesEntity.jclass, "jm_delete_1", StaticPagesEntity.jvm_delete_1)

StaticPagesEntity.jvm_dropTable_0 <- function(this) {
        returnStr <- JR.sendSuper(StaticPagesEntity.jclass, this, "jm_dropTable_0")
        return(returnStr)
}
JR.defineMethod(StaticPagesEntity.jclass, "jm_dropTable_0", StaticPagesEntity.jvm_dropTable_0)

StaticPagesEntity.jvm_update_1 <- function(this, updatedValues) {
        JR.sendSuper(StaticPagesEntity.jclass, this, "jm_updateWhere_3", JR.get(this$basicItemData, "KEYWORDS"), JR.send(updatedValues, "jm_get_1", JR.get(this$basicItemData, "KEYWORDS")), updatedValues)
}
JR.defineMethod(StaticPagesEntity.jclass, "jm_update_1", StaticPagesEntity.jvm_update_1)

StaticPagesEntity.jvm_createTableStatement_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "CREATE_TABLE")), "jm_append_1", this$TABLENAME), "jm_append_1", JR.get(this$sqlStrings, "START")), "jm_append_1", JR.get(StoreFrontData.jm_getInstance_0(), "NAME")), "jm_append_1", JR.get(this$sqlTypeStrings, "SIXTY_CHAR_COLUMN_NOT_NULL")), "jm_append_1", JR.get(this$basicItemData, "KEYWORDS")), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", SearchData.jstatic_PAGE()), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", JR.get(this$sqlStrings, "PRIMARY_KEY")), "jm_append_1", JR.get(StoreFrontData.jm_getInstance_0(), "NAME")), "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "COMMA_SEP")), "jm_append_1", JR.get(this$basicItemData, "KEYWORDS")), "jm_append_1", JR.get(this$sqlStrings, "END"))
        return(JR.toString(stringBuffer))
}
JR.defineMethod(StaticPagesEntity.jclass, "jm_createTableStatement_0", StaticPagesEntity.jvm_createTableStatement_0)

StaticPagesEntity.jvm_createTable_0 <- function(this) {
        return(JR.sendSuper(StaticPagesEntity.jclass, this, "jm_createTable_1", JR.send(this, "jm_createTableStatement_0")))
}
JR.defineMethod(StaticPagesEntity.jclass, "jm_createTable_0", StaticPagesEntity.jvm_createTable_0)



