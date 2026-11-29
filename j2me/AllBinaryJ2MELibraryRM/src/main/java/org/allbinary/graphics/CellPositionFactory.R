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
# package org.allbinary.graphics

CellPositionFactory.jclass <- JR.newClass("CellPositionFactory", function() JObject.jclass, function() list(),
    list(logUtil = NULL, NONE = NULL, cellPositionArray = NULL, columns = 0, rows = 0), FALSE)
CellPositionFactory.jcell_SINGLETON <- NULL
CellPositionFactory.jclinitDone <- FALSE
CellPositionFactory.jclinit <- function() {
    if (!CellPositionFactory.jclinitDone) {
        CellPositionFactory.jclinitDone <<- TRUE
        CellPositionFactory.jcell_SINGLETON <<- CellPositionFactory.jnew_0()
    }
    invisible(NULL)
}
CellPositionFactory.jstatic_SINGLETON <- function() { CellPositionFactory.jclinit(); CellPositionFactory.jcell_SINGLETON }
CellPositionFactory.jsetstatic_SINGLETON <- function(jvalue) { CellPositionFactory.jclinit(); CellPositionFactory.jcell_SINGLETON <<- jvalue; invisible(jvalue) }

CellPositionFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$NONE <- CellPosition.jnew_4(JR.i32(-1), JR.i32(-1), JR.i32(-1), JR.i32(-1))
    this$cellPositionArray <- JR.newArray(NULL, 0, 0)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

CellPositionFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    CellPositionFactory.jfields(this)
    invisible(this)
}
CellPositionFactory.jnew_0 <- function() { this <- JR.newObject(CellPositionFactory.jclass); CellPositionFactory.jinit_0(this); this }

CellPositionFactory.jm_getInstance_0 <- function() {
        return(CellPositionFactory.jstatic_SINGLETON())
}

CellPositionFactory.jvm_init_2 <- function(this, columns, rows) {
        commonStrings <- CommonStrings.jm_getInstance_0()
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", "Init: columns: ")
        JR.send(stringBuffer, "jm_appendint_1", columns)
        JR.send(stringBuffer, "jm_append_1", " rows: ")
        JR.send(stringBuffer, "jm_appendint_1", rows)
        JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, JR.get(commonStrings, "INIT"))
        this$cellPositionArray <- JR.newArray(NULL, columns, rows)
        this$columns <- columns
        this$rows <- rows
        {
            column <- 0
            while (column < columns) {
            {
                row <- 0
                while (row < rows) {
                JR.send(this, "jm_createInstance_2", column, row)
                    row <- JR.i32(row + 1)
                }
            }
                column <- JR.i32(column + 1)
            }
        }
}
JR.defineMethod(CellPositionFactory.jclass, "jm_init_2", CellPositionFactory.jvm_init_2)

CellPositionFactory.jvm_getInstanceColRow_2 <- function(this, i_column, i_row) {
        jcaught1 <- tryCatch({
            return(JR.aget(JR.aget(this$cellPositionArray, i_column), i_row))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            commonStrings <- CommonStrings.jm_getInstance_0()
            JR.send(this$logUtil, "jm_put_4", JR.toString(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "columns: "), "jm_appendint_1", JR.send(this, "jm_getColumns_0")), "jm_append_1", " rows: "), "jm_appendint_1", JR.send(this, "jm_getRows_0")), "jm_append_1", " col: "), "jm_appendint_1", i_column), "jm_append_1", " row: "), "jm_appendint_1", i_row)), this, JR.get(commonStrings, "GET_INSTANCE"), e)
            return(this$NONE)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(CellPositionFactory.jclass, "jm_getInstanceColRow_2", CellPositionFactory.jvm_getInstanceColRow_2)

CellPositionFactory.jvm_createInstance_2 <- function(this, i_column, i_row) {
        cellPositionCanBeNull <- JR.aget(JR.aget(this$cellPositionArray, i_column), i_row)
        if (is.null(cellPositionCanBeNull)) {
            cellPositionCanBeNull <- CellPosition.jnew_4(i_column, i_row, this$columns, this$rows)
            JR.aset(JR.aget(this$cellPositionArray, i_column), i_row, cellPositionCanBeNull)
        }
        return(cellPositionCanBeNull)
}
JR.defineMethod(CellPositionFactory.jclass, "jm_createInstance_2", CellPositionFactory.jvm_createInstance_2)

CellPositionFactory.jvm_getColumns_0 <- function(this) {
        return(this$columns)
}
JR.defineMethod(CellPositionFactory.jclass, "jm_getColumns_0", CellPositionFactory.jvm_getColumns_0)

CellPositionFactory.jvm_getRows_0 <- function(this) {
        return(this$rows)
}
JR.defineMethod(CellPositionFactory.jclass, "jm_getRows_0", CellPositionFactory.jvm_getRows_0)



