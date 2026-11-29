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
# package org.allbinary.graphics.form.item

CommandTextItemArrayFactory.jclass <- JR.newClass("CommandTextItemArrayFactory", function() JObject.jclass, function() list(),
    list(list = NULL, visitorInterface = NULL), FALSE)
CommandTextItemArrayFactory.jclinitDone <- FALSE
CommandTextItemArrayFactory.jclinit <- function() {
    if (!CommandTextItemArrayFactory.jclinitDone) {
        CommandTextItemArrayFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CommandTextItemArrayFactory.jfields <- function(this) {
    this$list <- BasicArrayListD.jnew_0()
    invisible(NULL)
    invisible(NULL)
}

CommandTextItemArrayFactory.jinit_1 <- function(this, visitorInterface) {
    JObject.jinit_0(this)
    CommandTextItemArrayFactory.jfields(this)
        this$visitorInterface <- visitorInterface
    invisible(this)
}
CommandTextItemArrayFactory.jnew_1 <- function(jp1) { this <- JR.newObject(CommandTextItemArrayFactory.jclass); CommandTextItemArrayFactory.jinit_1(this, jp1); this }

CommandTextItemArrayFactory.jvm_getInstance_3 <- function(this, vector, backgroundBasicColor, foregroundBasicColor) {
        vectorUtil <- VectorUtil.jm_getInstance_0()
        size <- JR.send(vectorUtil, "jm_getSize_1", vector)
        JR.send(this$list, "jm_clear_0")
        textItem <- NULL
        priorityLimit <- 7
        displayInfo <- DisplayInfoSingleton.jm_getInstance_0()
        isLargeEnoughDisplayForBigMenu <- (JR.send(displayInfo, "jm_isPortrait_0") && JR.send(displayInfo, "jm_getLastHeight_0") >= JR.get(ScreenInfo.jm_getInstance_0(), "MEDIUM_WIDTH")) || (!JR.send(displayInfo, "jm_isPortrait_0") && JR.send(displayInfo, "jm_getLastWidth_0") >= JR.get(ScreenInfo.jm_getInstance_0(), "MEDIUM_WIDTH"))
        if (!isLargeEnoughDisplayForBigMenu && size > 3) {
            priorityLimit <- 3
        }
        command <- NULL
        {
            index <- 0
            while (index < size) {
            command <- JR.send(vectorUtil, "jm_elementAt_2", vector, index)
            if (JR.send(command, "jm_getPriority_0") < priorityLimit) {
                aBoolean <- JR.send(this$visitorInterface, "jm_visit_1", command)
                if (JR.send(aBoolean, "jm_booleanValue_0")) {
                    textItem <- CommandTextItem.jnew_5(command, LcduiImageItem.jstatic_LAYOUT_DEFAULT(), JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), backgroundBasicColor, foregroundBasicColor)
                    JR.send(this$list, "jm_add_1", textItem)
                }
            }
                index <- JR.i32(index + 1)
            }
        }
        textItemArray <- JR.newArray(NULL, JR.send(this$list, "jm_size_0"))
        size2 <- JR.alength(textItemArray)
        {
            index <- 0
            while (index < size2) {
            JR.aset(textItemArray, index, JR.aget(JR.get(this$list, "objectArray"), index))
                index <- JR.i32(index + 1)
            }
        }
        return(textItemArray)
}
JR.defineMethod(CommandTextItemArrayFactory.jclass, "jm_getInstance_3", CommandTextItemArrayFactory.jvm_getInstance_3)



