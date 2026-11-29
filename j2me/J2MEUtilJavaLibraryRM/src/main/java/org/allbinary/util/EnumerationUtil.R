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
# package org.allbinary.util

#ArkTs does not have this.  So this is for the ArkTs build.
EnumerationUtil.jclass <- JR.newClass("EnumerationUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
EnumerationUtil.jcell_instance <- NULL
EnumerationUtil.jclinitDone <- FALSE
EnumerationUtil.jclinit <- function() {
    if (!EnumerationUtil.jclinitDone) {
        EnumerationUtil.jclinitDone <<- TRUE
        EnumerationUtil.jcell_instance <<- EnumerationUtil.jnew_0()
    }
    invisible(NULL)
}
EnumerationUtil.jstatic_instance <- function() { EnumerationUtil.jclinit(); EnumerationUtil.jcell_instance }
EnumerationUtil.jsetstatic_instance <- function(jvalue) { EnumerationUtil.jclinit(); EnumerationUtil.jcell_instance <<- jvalue; invisible(jvalue) }

EnumerationUtil.jfields <- function(this) {
    invisible(NULL)
}
EnumerationUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    EnumerationUtil.jfields(this)
    invisible(this)
}
EnumerationUtil.jnew_0 <- function() { this <- JR.newObject(EnumerationUtil.jclass); EnumerationUtil.jinit_0(this); this }

EnumerationUtil.jm_getInstance_0 <- function() {
        return(EnumerationUtil.jstatic_instance())
}

EnumerationUtil.jvm_hasMoreElements_1 <- function(this, enumeration) {
        return(JR.send(enumeration, "jm_hasMoreElements_0"))
}
JR.defineMethod(EnumerationUtil.jclass, "jm_hasMoreElements_1", EnumerationUtil.jvm_hasMoreElements_1)

EnumerationUtil.jvm_nextElement_1 <- function(this, enumeration) {
        return(JR.send(enumeration, "jm_nextElement_0"))
}
JR.defineMethod(EnumerationUtil.jclass, "jm_nextElement_1", EnumerationUtil.jvm_nextElement_1)

EnumerationUtil.jvm_getAsArray_1 <- function(this, enumeration) {
        basicArrayList <- BasicArrayListD.jnew_0()
        while (JR.send(this, "jm_hasMoreElements_1", enumeration)) {
            JR.send(basicArrayList, "jm_add_1", JR.send(this, "jm_nextElement_1", enumeration))
        }
        return(JR.send(basicArrayList, "jm_toArray_0"))
}
JR.defineMethod(EnumerationUtil.jclass, "jm_getAsArray_1", EnumerationUtil.jvm_getAsArray_1)



