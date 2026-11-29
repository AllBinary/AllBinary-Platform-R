# 
# AllBinary Open License Version 1 
# Copyright (c) 2026 AllBinary 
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
# package org.allbinary.logic

VectorUtil.jclass <- JR.newClass("VectorUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
VectorUtil.jcell_instance <- NULL
VectorUtil.jclinitDone <- FALSE
VectorUtil.jclinit <- function() {
    if (!VectorUtil.jclinitDone) {
        VectorUtil.jclinitDone <<- TRUE
        VectorUtil.jcell_instance <<- VectorUtil.jnew_0()
    }
    invisible(NULL)
}
VectorUtil.jstatic_instance <- function() { VectorUtil.jclinit(); VectorUtil.jcell_instance }
VectorUtil.jsetstatic_instance <- function(jvalue) { VectorUtil.jclinit(); VectorUtil.jcell_instance <<- jvalue; invisible(jvalue) }

VectorUtil.jfields <- function(this) {
    invisible(NULL)
}
VectorUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    VectorUtil.jfields(this)
    invisible(this)
}
VectorUtil.jnew_0 <- function() { this <- JR.newObject(VectorUtil.jclass); VectorUtil.jinit_0(this); this }

VectorUtil.jm_getInstance_0 <- function() {
        return(VectorUtil.jstatic_instance())
}

VectorUtil.jvm_getSize_1 <- function(this, anyType) {
        vector <- anyType
        return(JR.send(vector, "jm_size_0"))
}
JR.defineMethod(VectorUtil.jclass, "jm_getSize_1", VectorUtil.jvm_getSize_1)

VectorUtil.jvm_elementAt_2 <- function(this, anyType, index) {
        vector <- anyType
        return(JR.send(vector, "jm_elementAt_1", index))
}
JR.defineMethod(VectorUtil.jclass, "jm_elementAt_2", VectorUtil.jvm_elementAt_2)



