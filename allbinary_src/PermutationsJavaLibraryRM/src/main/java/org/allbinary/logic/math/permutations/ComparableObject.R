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
# package org.allbinary.logic.math.permutations

ComparableObject.jclass <- JR.newClass("ComparableObject", function() JObject.jclass, function() list(Comparable.jclass),
    list(), FALSE)
ComparableObject.jclinitDone <- FALSE
ComparableObject.jclinit <- function() {
    if (!ComparableObject.jclinitDone) {
        ComparableObject.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ComparableObject.jfields <- function(this) {
    invisible(NULL)
}
ComparableObject.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ComparableObject.jfields(this)
    invisible(this)
}
ComparableObject.jnew_0 <- function() { this <- JR.newObject(ComparableObject.jclass); ComparableObject.jinit_0(this); this }

ComparableObject.jvm_compareTo_1 <- function(this, anyType) {
        if (JR.send(TsUtil.jm_getInstance_0(), "jm_hashCode_1", this) < JR.send(TsUtil.jm_getInstance_0(), "jm_hashCode_1", anyType)) {
            return(JR.i32(-1))
        } else if (JR.send(TsUtil.jm_getInstance_0(), "jm_hashCode_1", this) > JR.send(TsUtil.jm_getInstance_0(), "jm_hashCode_1", anyType)) {
            return(1)
        }
        return(0)
}
JR.defineMethod(ComparableObject.jclass, "jm_compareTo_1", ComparableObject.jvm_compareTo_1)



