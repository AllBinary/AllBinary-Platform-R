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

CellPosition.jclass <- JR.newClass("CellPosition", function() V.jclass, function() list(),
    list(id = 0, column = 0, row = 0), FALSE)
CellPosition.jclinitDone <- FALSE
CellPosition.jclinit <- function() {
    if (!CellPosition.jclinitDone) {
        CellPosition.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CellPosition.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

CellPosition.jinit_4 <- function(this, column, row, columns, rows) {
    V.jinit_0(this)
    CellPosition.jfields(this)
        this$column <- column
        this$row <- row
        this$id <- JR.i32((JR.imul(row, columns)) + column)
    invisible(this)
}
CellPosition.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(CellPosition.jclass); CellPosition.jinit_4(this, jp1, jp2, jp3, jp4); this }

CellPosition.jvm_getColumn_0 <- function(this) {
        return(this$column)
}
JR.defineMethod(CellPosition.jclass, "jm_getColumn_0", CellPosition.jvm_getColumn_0)

CellPosition.jvm_getRow_0 <- function(this) {
        return(this$row)
}
JR.defineMethod(CellPosition.jclass, "jm_getRow_0", CellPosition.jvm_getRow_0)

CellPosition.jvm_toString_0 <- function(this) {
        return(CellPosition.jm_toStringColRow_2(JR.send(this, "jm_getColumn_0"), JR.send(this, "jm_getRow_0")))
}
JR.defineMethod(CellPosition.jclass, "jm_toString_0", CellPosition.jvm_toString_0)

CellPosition.jm_toStringCellPosition_1 <- function(basicGeographicMapCellPosition) {
        return(CellPosition.jm_toStringColRow_2(JR.send(basicGeographicMapCellPosition, "jm_getColumn_0"), JR.send(basicGeographicMapCellPosition, "jm_getRow_0")))
}

CellPosition.jm_toStringColRow_2 <- function(i_column, i_row) {
        stringBuffer <- StringMaker.jnew_0()
        commonSeps <- CommonSeps.jm_getInstance_0()
        JR.send(stringBuffer, "jm_append_1", JR.get(commonSeps, "PARENTHESIS_OPEN"))
        JR.send(stringBuffer, "jm_appendint_1", i_column)
        JR.send(stringBuffer, "jm_append_1", JR.get(commonSeps, "COMMA"))
        JR.send(stringBuffer, "jm_appendint_1", i_row)
        JR.send(stringBuffer, "jm_append_1", JR.get(commonSeps, "PARENTHESIS_CLOSE"))
        return(JR.toString(stringBuffer))
}

CellPosition.jvm_getId_0 <- function(this) {
        return(this$id)
}
JR.defineMethod(CellPosition.jclass, "jm_getId_0", CellPosition.jvm_getId_0)



