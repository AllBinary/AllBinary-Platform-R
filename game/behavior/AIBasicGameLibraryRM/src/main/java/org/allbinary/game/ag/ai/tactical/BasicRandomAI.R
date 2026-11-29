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
# package org.allbinary.game.ag.ai.tactical

BasicRandomAI.jclass <- JR.newClass("BasicRandomAI", function() BasicAI.jclass, function() list(),
    list(i_random = 0, inputProbability = NULL, visitor = NULL, keyArray = NULL, myRandomFactory = NULL), FALSE)
BasicRandomAI.jclinitDone <- FALSE
BasicRandomAI.jclinit <- function() {
    if (!BasicRandomAI.jclinitDone) {
        BasicRandomAI.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BasicRandomAI.jfields <- function(this) {
    this$i_random <- 0
    invisible(NULL)
    invisible(NULL)
    this$keyArray <- JR.arrayOf(numeric(0), Canvas.jstatic_UP(), Canvas.jstatic_DOWN(), Canvas.jstatic_LEFT(), Canvas.jstatic_RIGHT(), Canvas.jstatic_KEY_NUM1(), Canvas.jstatic_KEY_NUM7(), Canvas.jstatic_KEY_NUM9())
    this$myRandomFactory <- MyRandomFactory.jm_getInstance_0()
    invisible(NULL)
}

BasicRandomAI.jinit_4 <- function(this, ownerLayerInterface, gameInput, inputProbability, visitor) {
        BasicAI.jinit_2(this, ownerLayerInterface, gameInput)
        BasicRandomAI.jfields(this)
        this$inputProbability <- inputProbability
        this$visitor <- visitor
    invisible(this)
}
BasicRandomAI.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(BasicRandomAI.jclass); BasicRandomAI.jinit_4(this, jp1, jp2, jp3, jp4); this }

BasicRandomAI.jvm_processAI_1 <- function(this, allBinaryLayerManager) {
        if (JR.send(JR.send(this$inputProbability, "jm_getTimeDelayHelper_0"), "jm_isTime_1", JR.get(GameTickTimeDelayHelperFactory.jm_getInstance_0(), "startTime"))) {
            this$i_random <- JR.send(this$myRandomFactory, "jm_getAbsoluteNextInt_1", JR.send(this$inputProbability, "jm_getMax_0"))
            repeat_ <- FALSE
            repeatLikelyhoodIntegerArray <- JR.send(this$inputProbability, "jm_getRepeatLikelyhoodIntegerArray_0")
            if (JR.send(this, "jm_getLastKey_0") != JR.i32(-1) && JR.send(JR.aget(repeatLikelyhoodIntegerArray, JR.send(this, "jm_getLastKey_0")), "jm_intValue_0") >= this$i_random) {
                repeat_ <- TRUE
            }
            if (!repeat_) {
                likelyhoodIntegerArray <- JR.send(this$inputProbability, "jm_getLikelyhoodIntegerArray_0")
                this$i_random <- JR.send(this$myRandomFactory, "jm_getAbsoluteNextInt_1", JR.send(this$inputProbability, "jm_getMax_0"))
                size <- JR.alength(this$keyArray)
                likelyhoodIntegerKeyArray <- NULL
                {
                    index <- 0
                    while (index < size) {
                    key <- JR.aget(this$keyArray, index)
                    likelyhoodIntegerKeyArray <- JR.aget(likelyhoodIntegerArray, key)
                    if (JR.alength(likelyhoodIntegerArray) >= key && !is.null(JR.aget(likelyhoodIntegerKeyArray, 0))) {
                        if (this$i_random >= JR.send(JR.aget(likelyhoodIntegerKeyArray, 0), "jm_intValue_0") && this$i_random < JR.send(JR.aget(likelyhoodIntegerKeyArray, 1), "jm_intValue_0")) {
                            JR.send(this, "jm_setLastKey_1", key)
                            break
                        }
                    }
                        index <- JR.i32(index + 1)
                    }
                }
            }
            JR.send(this$visitor, "jm_visit_1", this)
        }
}
JR.defineMethod(BasicRandomAI.jclass, "jm_processAI_1", BasicRandomAI.jvm_processAI_1)



