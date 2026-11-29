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

RandomRotationFactory.jclass <- JR.newClass("RandomRotationFactory", function() JObject.jclass, function() list(),
    list(myRandomFactory = NULL, angleFactory = NULL), FALSE)
RandomRotationFactory.jcell_instance <- NULL
RandomRotationFactory.jclinitDone <- FALSE
RandomRotationFactory.jclinit <- function() {
    if (!RandomRotationFactory.jclinitDone) {
        RandomRotationFactory.jclinitDone <<- TRUE
        RandomRotationFactory.jcell_instance <<- RandomRotationFactory.jnew_0()
    }
    invisible(NULL)
}
RandomRotationFactory.jstatic_instance <- function() { RandomRotationFactory.jclinit(); RandomRotationFactory.jcell_instance }
RandomRotationFactory.jsetstatic_instance <- function(jvalue) { RandomRotationFactory.jclinit(); RandomRotationFactory.jcell_instance <<- jvalue; invisible(jvalue) }

RandomRotationFactory.jfields <- function(this) {
    this$myRandomFactory <- MyRandomFactory.jm_getInstance_0()
    this$angleFactory <- AngleFactory.jm_getInstance_0()
    invisible(NULL)
}
RandomRotationFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    RandomRotationFactory.jfields(this)
    invisible(this)
}
RandomRotationFactory.jnew_0 <- function() { this <- JR.newObject(RandomRotationFactory.jclass); RandomRotationFactory.jinit_0(this); this }

RandomRotationFactory.jm_getInstance_0 <- function() {
        return(RandomRotationFactory.jstatic_instance())
}

RandomRotationFactory.jvm_getInstanceList_2 <- function(this, vector, howMuch) {
        graphicsPipe <- BasicGraphicsPipeline.jnew_1(vector)
        JR.send(graphicsPipe, "jm_createMatrix_0")
        JR.send(graphicsPipe, "jm_rotateToAngle_1", JR.send(this$angleFactory, "jm_getAt_1", JR.send(this, "jm_getNextRandomAngle_1", howMuch)))
        return(JR.send(graphicsPipe, "jm_getMatrix_0"))
}
JR.defineMethod(RandomRotationFactory.jclass, "jm_getInstanceList_2", RandomRotationFactory.jvm_getInstanceList_2)

RandomRotationFactory.jvm_getNextRandomAngle_1 <- function(this, howMuch) {
        return(JR.send(this$myRandomFactory, "jm_getNextInt_1", JR.imul(howMuch, 10)))
}
JR.defineMethod(RandomRotationFactory.jclass, "jm_getNextRandomAngle_1", RandomRotationFactory.jvm_getNextRandomAngle_1)



