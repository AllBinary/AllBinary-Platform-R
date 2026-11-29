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
# package org.allbinary.media.audio

CompositeSound.jclass <- JR.newClass("CompositeSound", function() Sound.jclass, function() list(),
    list(), FALSE)
CompositeSound.jclinitDone <- FALSE
CompositeSound.jclinit <- function() {
    if (!CompositeSound.jclinitDone) {
        CompositeSound.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CompositeSound.jfields <- function(this) {
    invisible(NULL)
}

CompositeSound.jinit_1 <- function(this, resource) {
        Sound.jinit_1(this, resource)
        CompositeSound.jfields(this)
    invisible(this)
}
CompositeSound.jnew_1 <- function(jp1) { this <- JR.newObject(CompositeSound.jclass); CompositeSound.jinit_1(this, jp1); this }

CompositeSound.jvm_init_0 <- function(this) {
        JR.send(this, "jm_setPlayerP_1", PlayerComposite.jnew_2(AllBinaryMediaManager.jm_createPlayer_1(JR.send(this, "jm_getResource_0")), 570))
}
JR.defineMethod(CompositeSound.jclass, "jm_init_0", CompositeSound.jvm_init_0)



