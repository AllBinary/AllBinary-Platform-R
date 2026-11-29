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
# package org.allbinary.logic.util.event

AllBinaryEventObject.jclass <- JR.newClass("AllBinaryEventObject", function() JObject.jclass, function() list(),
    list(source = NULL), FALSE)
AllBinaryEventObject.jcell_NULL_EVENT <- NULL
AllBinaryEventObject.jclinitDone <- FALSE
AllBinaryEventObject.jclinit <- function() {
    if (!AllBinaryEventObject.jclinitDone) {
        AllBinaryEventObject.jclinitDone <<- TRUE
        AllBinaryEventObject.jcell_NULL_EVENT <<- AllBinaryEventObject.jnew_1(JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))
    }
    invisible(NULL)
}
AllBinaryEventObject.jstatic_NULL_EVENT <- function() { AllBinaryEventObject.jclinit(); AllBinaryEventObject.jcell_NULL_EVENT }
AllBinaryEventObject.jsetstatic_NULL_EVENT <- function(jvalue) { AllBinaryEventObject.jclinit(); AllBinaryEventObject.jcell_NULL_EVENT <<- jvalue; invisible(jvalue) }

AllBinaryEventObject.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

AllBinaryEventObject.jinit_1 <- function(this, anyType) {
    JObject.jinit_0(this)
    AllBinaryEventObject.jfields(this)
        this$source <- anyType
    invisible(this)
}
AllBinaryEventObject.jnew_1 <- function(jp1) { this <- JR.newObject(AllBinaryEventObject.jclass); AllBinaryEventObject.jinit_1(this, jp1); this }

AllBinaryEventObject.jvm_getSource_0 <- function(this) {
        return(this$source)
}
JR.defineMethod(AllBinaryEventObject.jclass, "jm_getSource_0", AllBinaryEventObject.jvm_getSource_0)

AllBinaryEventObject.jvm_setSource_1 <- function(this, source) {
        this$source <- source
}
JR.defineMethod(AllBinaryEventObject.jclass, "jm_setSource_1", AllBinaryEventObject.jvm_setSource_1)



