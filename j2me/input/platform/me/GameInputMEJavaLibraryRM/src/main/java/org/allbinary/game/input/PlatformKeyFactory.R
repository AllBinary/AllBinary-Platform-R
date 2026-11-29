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
# package org.allbinary.game.input

PlatformKeyFactory.jclass <- JR.newClass("PlatformKeyFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
PlatformKeyFactory.jcell_instance <- NULL
PlatformKeyFactory.jclinitDone <- FALSE
PlatformKeyFactory.jclinit <- function() {
    if (!PlatformKeyFactory.jclinitDone) {
        PlatformKeyFactory.jclinitDone <<- TRUE
        PlatformKeyFactory.jcell_instance <<- JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT")
    }
    invisible(NULL)
}
PlatformKeyFactory.jstatic_instance <- function() { PlatformKeyFactory.jclinit(); PlatformKeyFactory.jcell_instance }
PlatformKeyFactory.jsetstatic_instance <- function(jvalue) { PlatformKeyFactory.jclinit(); PlatformKeyFactory.jcell_instance <<- jvalue; invisible(jvalue) }

PlatformKeyFactory.jfields <- function(this) {
    invisible(NULL)
}
PlatformKeyFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    PlatformKeyFactory.jfields(this)
    invisible(this)
}
PlatformKeyFactory.jnew_0 <- function() { this <- JR.newObject(PlatformKeyFactory.jclass); PlatformKeyFactory.jinit_0(this); this }

PlatformKeyFactory.jm_getInstance_0 <- function() {
        if (JR.same(PlatformKeyFactory.jstatic_instance(), JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))) {
            PlatformKeyFactory.jsetstatic_instance(PlatformKeyFactory.jnew_0())
        }
        return(PlatformKeyFactory.jstatic_instance())
}

PlatformKeyFactory.jvm_getString_1 <- function(this, keyCode) {
        return(J2MEGameKey.jm_getString_1(keyCode))
}
JR.defineMethod(PlatformKeyFactory.jclass, "jm_getString_1", PlatformKeyFactory.jvm_getString_1)

PlatformKeyFactory.jvm_isSubmission_1 <- function(this, input) {
        return(JR.send(J2MEKeyFactory.jm_getInstance_0(), "jm_isSubmission_1", input))
}
JR.defineMethod(PlatformKeyFactory.jclass, "jm_isSubmission_1", PlatformKeyFactory.jvm_isSubmission_1)

PlatformKeyFactory.jvm_isDelete_1 <- function(this, input) {
        return(JR.send(J2MEKeyFactory.jm_getInstance_0(), "jm_isDelete_1", input))
}
JR.defineMethod(PlatformKeyFactory.jclass, "jm_isDelete_1", PlatformKeyFactory.jvm_isDelete_1)

PlatformKeyFactory.jvm_isBackSpace_1 <- function(this, input) {
        return(JR.send(J2MEKeyFactory.jm_getInstance_0(), "jm_isBackSpace_1", input))
}
JR.defineMethod(PlatformKeyFactory.jclass, "jm_isBackSpace_1", PlatformKeyFactory.jvm_isBackSpace_1)

PlatformKeyFactory.jvm_isLeft_1 <- function(this, input) {
        return(JR.send(J2MEKeyFactory.jm_getInstance_0(), "jm_isLeft_1", input))
}
JR.defineMethod(PlatformKeyFactory.jclass, "jm_isLeft_1", PlatformKeyFactory.jvm_isLeft_1)

PlatformKeyFactory.jvm_isRight_1 <- function(this, input) {
        return(JR.send(J2MEKeyFactory.jm_getInstance_0(), "jm_isRight_1", input))
}
JR.defineMethod(PlatformKeyFactory.jclass, "jm_isRight_1", PlatformKeyFactory.jvm_isRight_1)

PlatformKeyFactory.jvm_isUp_1 <- function(this, input) {
        return(JR.send(J2MEKeyFactory.jm_getInstance_0(), "jm_isUp_1", input))
}
JR.defineMethod(PlatformKeyFactory.jclass, "jm_isUp_1", PlatformKeyFactory.jvm_isUp_1)

PlatformKeyFactory.jvm_isDown_1 <- function(this, input) {
        return(JR.send(J2MEKeyFactory.jm_getInstance_0(), "jm_isDown_1", input))
}
JR.defineMethod(PlatformKeyFactory.jclass, "jm_isDown_1", PlatformKeyFactory.jvm_isDown_1)

PlatformKeyFactory.jvm_isEnter_1 <- function(this, input) {
        return(JR.send(J2MEKeyFactory.jm_getInstance_0(), "jm_isEnter_1", input))
}
JR.defineMethod(PlatformKeyFactory.jclass, "jm_isEnter_1", PlatformKeyFactory.jvm_isEnter_1)



