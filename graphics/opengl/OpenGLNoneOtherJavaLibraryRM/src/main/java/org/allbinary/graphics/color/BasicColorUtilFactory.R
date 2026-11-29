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
# package org.allbinary.graphics.color

BasicColorUtilFactory.jclass <- JR.newClass("BasicColorUtilFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
BasicColorUtilFactory.jclinitDone <- FALSE
BasicColorUtilFactory.jclinit <- function() {
    if (!BasicColorUtilFactory.jclinitDone) {
        BasicColorUtilFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BasicColorUtilFactory.jfields <- function(this) {
    invisible(NULL)
}
BasicColorUtilFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    BasicColorUtilFactory.jfields(this)
    invisible(this)
}
BasicColorUtilFactory.jnew_0 <- function() { this <- JR.newObject(BasicColorUtilFactory.jclass); BasicColorUtilFactory.jinit_0(this); this }

BasicColorUtilFactory.jm_getInstance_0 <- function() {
        return(BasicColorUtil.jm_getInstance_0())
}



