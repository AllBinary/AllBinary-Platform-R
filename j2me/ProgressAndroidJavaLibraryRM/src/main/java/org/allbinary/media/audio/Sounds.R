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

Sounds.jclass <- JR.newClass("Sounds", function() JObject.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL, soundStrings = NULL, soundsFactoryInterface = NULL), FALSE)
Sounds.jclinitDone <- FALSE
Sounds.jclinit <- function() {
    if (!Sounds.jclinitDone) {
        Sounds.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

Sounds.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$soundStrings <- SoundStrings.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

Sounds.jinit_1 <- function(this, soundsFactoryInterface) {
    JObject.jinit_0(this)
    Sounds.jfields(this)
        this$soundsFactoryInterface <- soundsFactoryInterface
    invisible(this)
}
Sounds.jnew_1 <- function(jp1) { this <- JR.newObject(Sounds.jclass); Sounds.jinit_1(this, jp1); this }

Sounds.jvm_init_0 <- function(this) {
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "INIT"))
        commonLabels <- CommonLabels.jm_getInstance_0()
        progressCanvas <- ProgressCanvasFactory.jm_getInstance_0()
        JR.send(this$soundsFactoryInterface, "jm_init_0")
        soundInterfaceArray <- JR.send(this$soundsFactoryInterface, "jm_getSoundInterfaceArray_0")
        smallIntegerSingletonFactory <- SmallIntegerSingletonFactory.jm_getInstance_0()
        indexInteger <- NULL
        indexString <- NULL
        stringBuffer <- StringMaker.jnew_0()
        {
            i <- 0
            while (i < JR.alength(soundInterfaceArray)) {
            soundInterfaceCanBeNull <- JR.aget(soundInterfaceArray, i)
            if (!is.null(soundInterfaceCanBeNull)) {
                indexInteger <- JR.send(smallIntegerSingletonFactory, "jm_getAt_1", i)
                indexString <- JR.toString(indexInteger)
                JR.send(stringBuffer, "jm_delete_2", 0, JR.send(stringBuffer, "jm_length_0"))
                JR.send(stringBuffer, "jm_append_1", JR.get(commonLabels, "INDEX_LABEL"))
                JR.send(stringBuffer, "jm_append_1", indexString)
                JR.send(stringBuffer, "jm_append_1", JR.get(this$soundStrings, "SOUND"))
                JR.send(stringBuffer, "jm_append_1", JR.className(soundInterfaceCanBeNull))
                JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, JR.get(this$commonStrings, "INIT"))
                JR.send(soundInterfaceCanBeNull, "jm_init_0")
                JR.send(progressCanvas, "jm_addNormalPortion_2", 100, JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.get(this$soundStrings, "INIT_SOUND")), "jm_append_1", indexString)))
            }
                i <- JR.i32(i + 1)
            }
        }
        JR.send(this$soundsFactoryInterface, "jm_setInitialized_1", TRUE)
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "END"), this, JR.get(this$commonStrings, "INIT"))
}
JR.defineMethod(Sounds.jclass, "jm_init_0", Sounds.jvm_init_0)

Sounds.jvm_stopAll_0 <- function(this) {
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$soundStrings, "STOP_ALL"))
        soundInterfaceArray <- JR.send(this$soundsFactoryInterface, "jm_getSoundInterfaceArray_0")
        progressCanvas <- ProgressCanvasFactory.jm_getInstance_0()
        player <- NULL
        {
            index <- 0
            while (index < JR.alength(soundInterfaceArray)) {
            if (!is.null(JR.aget(soundInterfaceArray, index))) {
                player <- JR.send(JR.aget(soundInterfaceArray, index), "jm_getPlayerP_0")
                if (!is.null(player)) {
                    JR.send(player, "jm_stop_0")
                    JR.send(progressCanvas, "jm_addPortion_3", 100, JR.get(this$soundStrings, "STOPPING_SOUND"), index)
                }
            }
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(Sounds.jclass, "jm_stopAll_0", Sounds.jvm_stopAll_0)

Sounds.jvm_closeAll_0 <- function(this) {
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$soundStrings, "CLOSE_ALL"))
        soundInterfaceArray <- JR.send(this$soundsFactoryInterface, "jm_getSoundInterfaceArray_0")
        progressCanvas <- ProgressCanvasFactory.jm_getInstance_0()
        player <- NULL
        {
            index <- 0
            while (index < JR.alength(soundInterfaceArray)) {
            if (!is.null(JR.aget(soundInterfaceArray, index))) {
                player <- JR.send(JR.aget(soundInterfaceArray, index), "jm_getPlayerP_0")
                if (!is.null(player)) {
                    JR.send(player, "jm_close_0")
                    JR.send(progressCanvas, "jm_addPortion_3", 100, JR.get(this$soundStrings, "CLOSING_SOUND"), index)
                }
            }
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(Sounds.jclass, "jm_closeAll_0", Sounds.jvm_closeAll_0)



