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
# package org.allbinary.logic.util.visitor

Visitor.jclass <- JR.newClass("Visitor", function() JObject.jclass, function() list(VisitorInterface.jclass),
    list(nullUtil = NULL), FALSE)
Visitor.jcell_instance <- NULL
Visitor.jclinitDone <- FALSE
Visitor.jclinit <- function() {
    if (!Visitor.jclinitDone) {
        Visitor.jclinitDone <<- TRUE
        Visitor.jcell_instance <<- Visitor.jnew_0()
    }
    invisible(NULL)
}
Visitor.jstatic_instance <- function() { Visitor.jclinit(); Visitor.jcell_instance }
Visitor.jsetstatic_instance <- function(jvalue) { Visitor.jclinit(); Visitor.jcell_instance <<- jvalue; invisible(jvalue) }

Visitor.jfields <- function(this) {
    this$nullUtil <- NullUtil.jm_getInstance_0()
    invisible(NULL)
}
Visitor.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    Visitor.jfields(this)
    invisible(this)
}
Visitor.jnew_0 <- function() { this <- JR.newObject(Visitor.jclass); Visitor.jinit_0(this); this }

Visitor.jvm_visit_1 <- function(this, anyType) {
        return(JR.get(this$nullUtil, "NULL_OBJECT"))
}
JR.defineMethod(Visitor.jclass, "jm_visit_1", Visitor.jvm_visit_1)

Visitor.jm_getInstance_0 <- function() {
        return(Visitor.jstatic_instance())
}



