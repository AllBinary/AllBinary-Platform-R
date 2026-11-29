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
# package org.allbinary.graphics.pipeline

RandomTranslation.jclass <- JR.newClass("RandomTranslation", function() JObject.jclass, function() list(),
    list(), FALSE)
RandomTranslation.jclinitDone <- FALSE
RandomTranslation.jclinit <- function() {
    if (!RandomTranslation.jclinitDone) {
        RandomTranslation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

RandomTranslation.jfields <- function(this) {
    invisible(NULL)
}
RandomTranslation.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    RandomTranslation.jfields(this)
    invisible(this)
}
RandomTranslation.jnew_0 <- function() { this <- JR.newObject(RandomTranslation.jclass); RandomTranslation.jinit_0(this); this }

RandomTranslation.jm_getInstance_2 <- function(vector, howMuch) {
        myRandomFactory <- MyRandomFactory.jm_getInstance_0()
        x <- JR.i32(-JR.send(myRandomFactory, "jm_getNextInt_1", howMuch))
        y <- JR.send(myRandomFactory, "jm_getNextInt_1", howMuch)
        graphicsPipe <- BasicGraphicsPipeline.jnew_1(vector)
        JR.send(graphicsPipe, "jm_createMatrix_0")
        JR.send(graphicsPipe, "jm_translate_2", x, y)
        return(JR.send(graphicsPipe, "jm_getMatrix_0"))
}



