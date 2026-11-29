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
# package org.allbinary.logic.java.number

LongUtil.jclass <- JR.newClass("LongUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
LongUtil.jclinitDone <- FALSE
LongUtil.jclinit <- function() {
    if (!LongUtil.jclinitDone) {
        LongUtil.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

LongUtil.jfields <- function(this) {
    invisible(NULL)
}

LongUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    LongUtil.jfields(this)
    invisible(this)
}
LongUtil.jnew_0 <- function() { this <- JR.newObject(LongUtil.jclass); LongUtil.jinit_0(this); this }

LongUtil.jm_fillIn_1 <- function(end) {
        frameStringBuffer <- StringMaker.jnew_0()
        if (JR.send(frameStringBuffer, "jm_length_0") < LongData.jstatic_MAX_LONG_LENGTH()) {
            commonPhoneStrings <- CommonPhoneStrings.jm_getInstance_0()
            size <- JR.i32(LongData.jstatic_MAX_LONG_LENGTH() - JR.send(frameStringBuffer, "jm_length_0"))
            {
                index <- 0
                while (index < size) {
                JR.send(frameStringBuffer, "jm_append_1", JR.get(commonPhoneStrings, "ZERO"))
                    index <- JR.i32(index + 1)
                }
            }
        }
        JR.send(frameStringBuffer, "jm_append_1", end)
        return(JR.toString(frameStringBuffer))
}



