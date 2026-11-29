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
# package org.allbinary.data.tree.dom

DomData.jclass <- JR.newClass("DomData", function() JObject.jclass, function() list(),
    list(), FALSE)
DomData.jcell_ID <- NULL
DomData.jcell_CHILD <- NULL
DomData.jcell_NAME <- NULL
DomData.jcell_VALUE <- NULL
DomData.jcell_INDEX <- NULL
DomData.jclinitDone <- FALSE
DomData.jclinit <- function() {
    if (!DomData.jclinitDone) {
        DomData.jclinitDone <<- TRUE
        DomData.jcell_ID <<- "id"
        DomData.jcell_CHILD <<- "child"
        DomData.jcell_NAME <<- "name"
        DomData.jcell_VALUE <<- "value"
        DomData.jcell_INDEX <<- "index"
    }
    invisible(NULL)
}
DomData.jstatic_ID <- function() { DomData.jclinit(); DomData.jcell_ID }
DomData.jsetstatic_ID <- function(jvalue) { DomData.jclinit(); DomData.jcell_ID <<- jvalue; invisible(jvalue) }
DomData.jstatic_CHILD <- function() { DomData.jclinit(); DomData.jcell_CHILD }
DomData.jsetstatic_CHILD <- function(jvalue) { DomData.jclinit(); DomData.jcell_CHILD <<- jvalue; invisible(jvalue) }
DomData.jstatic_NAME <- function() { DomData.jclinit(); DomData.jcell_NAME }
DomData.jsetstatic_NAME <- function(jvalue) { DomData.jclinit(); DomData.jcell_NAME <<- jvalue; invisible(jvalue) }
DomData.jstatic_VALUE <- function() { DomData.jclinit(); DomData.jcell_VALUE }
DomData.jsetstatic_VALUE <- function(jvalue) { DomData.jclinit(); DomData.jcell_VALUE <<- jvalue; invisible(jvalue) }
DomData.jstatic_INDEX <- function() { DomData.jclinit(); DomData.jcell_INDEX }
DomData.jsetstatic_INDEX <- function(jvalue) { DomData.jclinit(); DomData.jcell_INDEX <<- jvalue; invisible(jvalue) }

DomData.jfields <- function(this) {
    invisible(NULL)
}

DomData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    DomData.jfields(this)
    invisible(this)
}
DomData.jnew_0 <- function() { this <- JR.newObject(DomData.jclass); DomData.jinit_0(this); this }



