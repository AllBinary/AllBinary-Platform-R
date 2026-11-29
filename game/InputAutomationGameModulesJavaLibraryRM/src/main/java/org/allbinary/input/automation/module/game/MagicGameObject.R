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
# package org.allbinary.input.automation.module.game

MagicGameObject.jclass <- JR.newClass("MagicGameObject", function() MeteredGameObject.jclass, function() list(MagicGameObjectInterface.jclass),
    list(MP_LABEL = NULL), FALSE)
MagicGameObject.jclinitDone <- FALSE
MagicGameObject.jclinit <- function() {
    if (!MagicGameObject.jclinitDone) {
        MagicGameObject.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

MagicGameObject.jfields <- function(this) {
    this$MP_LABEL <- "MP:"
    invisible(NULL)
}

MagicGameObject.jinit_4 <- function(this, bufferedImage, minX, maxX, y) {
        MeteredGameObject.jinit_4(this, bufferedImage, minX, maxX, y)
        MagicGameObject.jfields(this)
    invisible(this)
}
MagicGameObject.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(MagicGameObject.jclass); MagicGameObject.jinit_4(this, jp1, jp2, jp3, jp4); this }

MagicGameObject.jvm_toString_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "NEW_LINE"))
        JR.send(stringBuffer, "jm_append_1", this$MP_LABEL)
        JR.send(stringBuffer, "jm_append_1", JR.sendSuper(MagicGameObject.jclass, this, "jm_toString_0"))
        return(JR.toString(stringBuffer))
}
JR.defineMethod(MagicGameObject.jclass, "jm_toString_0", MagicGameObject.jvm_toString_0)



