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
# package org.allbinary.logic.system.os

NoOperatingSystem.jclass <- JR.newClass("NoOperatingSystem", function() GenericOperatingSystem.jclass, function() list(),
    list(), FALSE)
NoOperatingSystem.jcell_NO_OPERATING_SYSTEM <- NULL
NoOperatingSystem.jclinitDone <- FALSE
NoOperatingSystem.jclinit <- function() {
    if (!NoOperatingSystem.jclinitDone) {
        NoOperatingSystem.jclinitDone <<- TRUE
        NoOperatingSystem.jcell_NO_OPERATING_SYSTEM <<- GenericOperatingSystem.jnew_0()
    }
    invisible(NULL)
}
NoOperatingSystem.jstatic_NO_OPERATING_SYSTEM <- function() { NoOperatingSystem.jclinit(); NoOperatingSystem.jcell_NO_OPERATING_SYSTEM }
NoOperatingSystem.jsetstatic_NO_OPERATING_SYSTEM <- function(jvalue) { NoOperatingSystem.jclinit(); NoOperatingSystem.jcell_NO_OPERATING_SYSTEM <<- jvalue; invisible(jvalue) }

NoOperatingSystem.jfields <- function(this) {
    invisible(NULL)
}

NoOperatingSystem.jinit_0 <- function(this) {
    GenericOperatingSystem.jinit_0(this)
    NoOperatingSystem.jfields(this)
    invisible(this)
}
NoOperatingSystem.jnew_0 <- function() { this <- JR.newObject(NoOperatingSystem.jclass); NoOperatingSystem.jinit_0(this); this }



