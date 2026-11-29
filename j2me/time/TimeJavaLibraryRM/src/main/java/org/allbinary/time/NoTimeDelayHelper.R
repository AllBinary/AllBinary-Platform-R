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
# package org.allbinary.time

NoTimeDelayHelper.jclass <- JR.newClass("NoTimeDelayHelper", function() TimeDelayHelper.jclass, function() list(),
    list(), FALSE)
NoTimeDelayHelper.jcell_SINGLETON <- NULL
NoTimeDelayHelper.jclinitDone <- FALSE
NoTimeDelayHelper.jclinit <- function() {
    if (!NoTimeDelayHelper.jclinitDone) {
        NoTimeDelayHelper.jclinitDone <<- TRUE
        NoTimeDelayHelper.jcell_SINGLETON <<- NoTimeDelayHelper.jnew_0()
    }
    invisible(NULL)
}
NoTimeDelayHelper.jstatic_SINGLETON <- function() { NoTimeDelayHelper.jclinit(); NoTimeDelayHelper.jcell_SINGLETON }
NoTimeDelayHelper.jsetstatic_SINGLETON <- function(jvalue) { NoTimeDelayHelper.jclinit(); NoTimeDelayHelper.jcell_SINGLETON <<- jvalue; invisible(jvalue) }

NoTimeDelayHelper.jfields <- function(this) {
    invisible(NULL)
}

NoTimeDelayHelper.jinit_0 <- function(this) {
        TimeDelayHelper.jinit_1(this, 0)
        NoTimeDelayHelper.jfields(this)
    invisible(this)
}
NoTimeDelayHelper.jnew_0 <- function() { this <- JR.newObject(NoTimeDelayHelper.jclass); NoTimeDelayHelper.jinit_0(this); this }

NoTimeDelayHelper.jvm_isTimeTNT_0 <- function(this) {
        return(TRUE)
}
JR.defineMethod(NoTimeDelayHelper.jclass, "jm_isTimeTNT_0", NoTimeDelayHelper.jvm_isTimeTNT_0)

NoTimeDelayHelper.jvm_isTimeSinceTNT_1 <- function(this, delay) {
        return(TRUE)
}
JR.defineMethod(NoTimeDelayHelper.jclass, "jm_isTimeSinceTNT_1", NoTimeDelayHelper.jvm_isTimeSinceTNT_1)

NoTimeDelayHelper.jvm_isTime_1 <- function(this, currentTime) {
        return(TRUE)
}
JR.defineMethod(NoTimeDelayHelper.jclass, "jm_isTime_1", NoTimeDelayHelper.jvm_isTime_1)

NoTimeDelayHelper.jvm_isTimeSince_2 <- function(this, delay, currentTime) {
        return(TRUE)
}
JR.defineMethod(NoTimeDelayHelper.jclass, "jm_isTimeSince_2", NoTimeDelayHelper.jvm_isTimeSince_2)



