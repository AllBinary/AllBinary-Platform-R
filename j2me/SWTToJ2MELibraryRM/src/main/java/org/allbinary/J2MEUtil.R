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
# package org.allbinary

J2MEUtil.jclass <- JR.newClass("J2MEUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
J2MEUtil.jclinitDone <- FALSE
J2MEUtil.jclinit <- function() {
    if (!J2MEUtil.jclinitDone) {
        J2MEUtil.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

J2MEUtil.jfields <- function(this) {
    invisible(NULL)
}

J2MEUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    J2MEUtil.jfields(this)
    invisible(this)
}
J2MEUtil.jnew_0 <- function() { this <- JR.newObject(J2MEUtil.jclass); J2MEUtil.jinit_0(this); this }

J2MEUtil.jm_isJ2ME_0 <- function() {
        return(FALSE)
}

J2MEUtil.jm_isJ2SE_0 <- function() {
        return(FALSE)
}

J2MEUtil.jm_isHTML_0 <- function() {
        return(FALSE)
}



