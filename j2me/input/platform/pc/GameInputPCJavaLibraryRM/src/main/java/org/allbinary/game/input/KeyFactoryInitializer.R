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

KeyFactoryInitializer.jclass <- JR.newClass("KeyFactoryInitializer", function() Init.jclass, function() list(),
    list(logUtil = NULL), FALSE)
KeyFactoryInitializer.jclinitDone <- FALSE
KeyFactoryInitializer.jclinit <- function() {
    if (!KeyFactoryInitializer.jclinitDone) {
        KeyFactoryInitializer.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

KeyFactoryInitializer.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}
KeyFactoryInitializer.jinit_0 <- function(this) {
    Init.jinit_0(this)
    KeyFactoryInitializer.jfields(this)
    invisible(this)
}
KeyFactoryInitializer.jnew_0 <- function() { this <- JR.newObject(KeyFactoryInitializer.jclass); KeyFactoryInitializer.jinit_0(this); this }

KeyFactoryInitializer.jvm_init_0 <- function(this) {
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "INIT"))
        JR.send(SmallIntegerSingletonFactory.jm_getInstance_0(), "jm_initWithRange_2", 0x2D0, 6)
}
JR.defineMethod(KeyFactoryInitializer.jclass, "jm_init_0", KeyFactoryInitializer.jvm_init_0)



