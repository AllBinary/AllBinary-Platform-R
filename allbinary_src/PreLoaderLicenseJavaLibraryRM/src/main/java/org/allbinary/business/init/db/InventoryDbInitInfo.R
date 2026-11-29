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
# package org.allbinary.business.init.db

InventoryDbInitInfo.jclass <- JR.newClass("InventoryDbInitInfo", function() DbInitInfo.jclass, function() list(),
    list(), FALSE)
InventoryDbInitInfo.jcell_INITFILE <- NULL
InventoryDbInitInfo.jclinitDone <- FALSE
InventoryDbInitInfo.jclinit <- function() {
    if (!InventoryDbInitInfo.jclinitDone) {
        InventoryDbInitInfo.jclinitDone <<- TRUE
        InventoryDbInitInfo.jcell_INITFILE <<- "inventorydbinitdata.dat"
    }
    invisible(NULL)
}
InventoryDbInitInfo.jstatic_INITFILE <- function() { InventoryDbInitInfo.jclinit(); InventoryDbInitInfo.jcell_INITFILE }
InventoryDbInitInfo.jsetstatic_INITFILE <- function(jvalue) { InventoryDbInitInfo.jclinit(); InventoryDbInitInfo.jcell_INITFILE <<- jvalue; invisible(jvalue) }

InventoryDbInitInfo.jfields <- function(this) {
    invisible(NULL)
}

InventoryDbInitInfo.jinit_0 <- function(this) {
        DbInitInfo.jinit_2(this, InventoryDbInitInfo.jstatic_INITFILE(), TRUE)
        InventoryDbInitInfo.jfields(this)
    invisible(this)
}
InventoryDbInitInfo.jnew_0 <- function() { this <- JR.newObject(InventoryDbInitInfo.jclass); InventoryDbInitInfo.jinit_0(this); this }

InventoryDbInitInfo.jinit_1 <- function(this, read) {
        DbInitInfo.jinit_2(this, InventoryDbInitInfo.jstatic_INITFILE(), read)
        InventoryDbInitInfo.jfields(this)
    invisible(this)
}
InventoryDbInitInfo.jnew_1 <- function(jp1) { this <- JR.newObject(InventoryDbInitInfo.jclass); InventoryDbInitInfo.jinit_1(this, jp1); this }



