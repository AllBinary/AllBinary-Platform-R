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

AbSqlTablePresentation.jclass <- JR.newClass("AbSqlTablePresentation", function() AbSqlBasic.jclass, function() list(),
    list(), FALSE)
AbSqlTablePresentation.jclinitDone <- FALSE
AbSqlTablePresentation.jclinit <- function() {
    if (!AbSqlTablePresentation.jclinitDone) {
        AbSqlTablePresentation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AbSqlTablePresentation.jfields <- function(this) {
    invisible(NULL)
}

AbSqlTablePresentation.jinit_1 <- function(this, databaseConnectionInfoInterface) {
        AbSqlBasic.jinit_1(this, databaseConnectionInfoInterface)
        AbSqlTablePresentation.jfields(this)
    invisible(this)
}
AbSqlTablePresentation.jnew_1 <- function(jp1) { this <- JR.newObject(AbSqlTablePresentation.jclass); AbSqlTablePresentation.jinit_1(this, jp1); this }



