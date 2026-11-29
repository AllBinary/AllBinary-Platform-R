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

TestingInputSingleton.jclass <- JR.newClass("TestingInputSingleton", function() AllBinaryGameLayer.jclass, function() list(GameInputInterface.jclass),
    list(inputProcessorArray = NULL, testInputPaintable = NULL), FALSE)
TestingInputSingleton.jcell_instance <- NULL
TestingInputSingleton.jclinitDone <- FALSE
TestingInputSingleton.jclinit <- function() {
    if (!TestingInputSingleton.jclinitDone) {
        TestingInputSingleton.jclinitDone <<- TRUE
        TestingInputSingleton.jcell_instance <<- TestingInputSingleton.jnew_0()
    }
    invisible(NULL)
}
TestingInputSingleton.jstatic_instance <- function() { TestingInputSingleton.jclinit(); TestingInputSingleton.jcell_instance }
TestingInputSingleton.jsetstatic_instance <- function(jvalue) { TestingInputSingleton.jclinit(); TestingInputSingleton.jcell_instance <<- jvalue; invisible(jvalue) }

TestingInputSingleton.jfields <- function(this) {
    this$inputProcessorArray <- JR.newArray(NULL, JR.get(InputFactory.jm_getInstance_0(), "MAX"))
    this$testInputPaintable <- NullPaintable.jm_getInstance_0()
    invisible(NULL)
}

TestingInputSingleton.jinit_0 <- function(this) {
        AllBinaryGameLayer.jinit_3(this, JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), RectangleFactory.jstatic_SINGLETON(), ViewPosition.jm_getInstanceD_0())
        TestingInputSingleton.jfields(this)
        GameInputProcessorUtil.jm_init_1(this$inputProcessorArray)
    invisible(this)
}
TestingInputSingleton.jnew_0 <- function() { this <- JR.newObject(TestingInputSingleton.jclass); TestingInputSingleton.jinit_0(this); this }

TestingInputSingleton.jm_getInstance_0 <- function() {
        return(TestingInputSingleton.jstatic_instance())
}

TestingInputSingleton.jvm_initInputProcessors_0 <- function(this) {
}
JR.defineMethod(TestingInputSingleton.jclass, "jm_initInputProcessors_0", TestingInputSingleton.jvm_initInputProcessors_0)

TestingInputSingleton.jvm_initInputProcessorsForTestInput_1 <- function(this, aTestInputInterface) {
        testInputInterface <- aTestInputInterface
        this$testInputPaintable <- testInputInterface
        JR.aset(this$inputProcessorArray, Canvas.jstatic_UP(), local({
            jaclass <- JR.newClass("TestingInputSingleton$Anonymous", function() GameInputProcessor.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_processEvent_2", function(this, allbinaryLayerManager, gameKeyEvent) {
                JR.send(testInputInterface, "jm_up_0")
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            GameInputProcessor.jinit_0(jself)
            jself
        }))
        JR.aset(this$inputProcessorArray, Canvas.jstatic_DOWN(), local({
            jaclass <- JR.newClass("TestingInputSingleton$Anonymous", function() GameInputProcessor.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_processEvent_2", function(this, allbinaryLayerManager, gameKeyEvent) {
                JR.send(testInputInterface, "jm_down_0")
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            GameInputProcessor.jinit_0(jself)
            jself
        }))
        JR.aset(this$inputProcessorArray, Canvas.jstatic_LEFT(), local({
            jaclass <- JR.newClass("TestingInputSingleton$Anonymous", function() GameInputProcessor.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_processEvent_2", function(this, allbinaryLayerManager, gameKeyEvent) {
                JR.send(testInputInterface, "jm_left_0")
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            GameInputProcessor.jinit_0(jself)
            jself
        }))
        JR.aset(this$inputProcessorArray, Canvas.jstatic_RIGHT(), local({
            jaclass <- JR.newClass("TestingInputSingleton$Anonymous", function() GameInputProcessor.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_processEvent_2", function(this, allbinaryLayerManager, gameKeyEvent) {
                JR.send(testInputInterface, "jm_right_0")
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            GameInputProcessor.jinit_0(jself)
            jself
        }))
        JR.aset(this$inputProcessorArray, Canvas.jstatic_KEY_NUM7(), local({
            jaclass <- JR.newClass("TestingInputSingleton$Anonymous", function() GameInputProcessor.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_processEvent_2", function(this, allbinaryLayerManager, gameKeyEvent) {
                JR.send(testInputInterface, "jm_strafeLeft_0")
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            GameInputProcessor.jinit_0(jself)
            jself
        }))
        JR.aset(this$inputProcessorArray, Canvas.jstatic_KEY_NUM9(), local({
            jaclass <- JR.newClass("TestingInputSingleton$Anonymous", function() GameInputProcessor.jclass, function() list(), list(), FALSE)
            JR.defineMethod(jaclass, "jm_processEvent_2", function(this, allbinaryLayerManager, gameKeyEvent) {
                JR.send(testInputInterface, "jm_strafeRight_0")
})
            jself <- JR.newObject(jaclass)
            jself$.jouter <- this
            GameInputProcessor.jinit_0(jself)
            jself
        }))
        GameInputProcessorUtil.jm_init_1(this$inputProcessorArray)
}
JR.defineMethod(TestingInputSingleton.jclass, "jm_initInputProcessorsForTestInput_1", TestingInputSingleton.jvm_initInputProcessorsForTestInput_1)

TestingInputSingleton.jvm_processInputList_2 <- function(this, allbinaryLayerManager, list) {
        key <- 0
        gameKeyEvent <- NULL
        size <- JR.send(list, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            gameKeyEvent <- (JR.aget(JR.get(list, "objectArray"), index))
            key <- JR.send(gameKeyEvent, "jm_getKey_0")
            JR.send(JR.aget(this$inputProcessorArray, key), "jm_processEvent_2", allbinaryLayerManager, GameKeyEvent.jstatic_NONE())
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(TestingInputSingleton.jclass, "jm_processInputList_2", TestingInputSingleton.jvm_processInputList_2)

TestingInputSingleton.jvm_processInput_1 <- function(this, allbinaryLayerManager) {
        JR.send(this, "jm_processInputList_2", allbinaryLayerManager, JR.send(this, "jm_getGameKeyEventList_0"))
        JR.send(JR.send(this, "jm_getGameKeyEventList_0"), "jm_clear_0")
}
JR.defineMethod(TestingInputSingleton.jclass, "jm_processInput_1", TestingInputSingleton.jvm_processInput_1)

TestingInputSingleton.jvm_paint_1 <- function(this, graphics) {
        JR.send(this$testInputPaintable, "jm_paint_1", graphics)
}
JR.defineMethod(TestingInputSingleton.jclass, "jm_paint_1", TestingInputSingleton.jvm_paint_1)

TestingInputSingleton.jvm_implmentsGameInputInterface_0 <- function(this) {
        return(TRUE)
}
JR.defineMethod(TestingInputSingleton.jclass, "jm_implmentsGameInputInterface_0", TestingInputSingleton.jvm_implmentsGameInputInterface_0)



