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
# package org.allbinary.game.input.mapping

InputToGameKeyMapping.jclass <- JR.newClass("InputToGameKeyMapping", function() InputMapping.jclass, function() list(),
    list(gameKeyFactory = NULL, mappedGameKeys = NULL, platformToGameKeyMapping = NULL, negativePlatformToGameKeyMapping = NULL), FALSE)
InputToGameKeyMapping.jcell_instance <- NULL
InputToGameKeyMapping.jclinitDone <- FALSE
InputToGameKeyMapping.jclinit <- function() {
    if (!InputToGameKeyMapping.jclinitDone) {
        InputToGameKeyMapping.jclinitDone <<- TRUE
        InputToGameKeyMapping.jcell_instance <<- JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT")
    }
    invisible(NULL)
}
InputToGameKeyMapping.jstatic_instance <- function() { InputToGameKeyMapping.jclinit(); InputToGameKeyMapping.jcell_instance }
InputToGameKeyMapping.jsetstatic_instance <- function(jvalue) { InputToGameKeyMapping.jclinit(); InputToGameKeyMapping.jcell_instance <<- jvalue; invisible(jvalue) }

InputToGameKeyMapping.jfields <- function(this) {
    this$gameKeyFactory <- GameKeyFactory.jm_getInstance_0()
    this$mappedGameKeys <- JR.arrayOf(list(), JR.get(this$gameKeyFactory, "UP"), JR.get(this$gameKeyFactory, "DOWN"), JR.get(this$gameKeyFactory, "LEFT"), JR.get(this$gameKeyFactory, "RIGHT"))
    this$platformToGameKeyMapping <- JR.newArray(NULL, JR.get(InputFactory.jm_getInstance_0(), "MAX"))
    this$negativePlatformToGameKeyMapping <- JR.newArray(NULL, 0)
    invisible(NULL)
}

InputToGameKeyMapping.jinit_0 <- function(this) {
    InputMapping.jinit_0(this)
    InputToGameKeyMapping.jfields(this)
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
        JR.send(this, "jm_clear_0")
    invisible(this)
}
InputToGameKeyMapping.jnew_0 <- function() { this <- JR.newObject(InputToGameKeyMapping.jclass); InputToGameKeyMapping.jinit_0(this); this }

InputToGameKeyMapping.jm_getNullInstance_0 <- function() {
        if (JR.same(InputToGameKeyMapping.jstatic_instance(), JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))) {
            InputToGameKeyMapping.jsetstatic_instance(InputToGameKeyMapping.jnew_0())
        }
        return(InputToGameKeyMapping.jstatic_instance())
}

InputToGameKeyMapping.jvm_clear_0 <- function(this) {
        {
            index <- JR.i32(JR.alength(this$platformToGameKeyMapping) - 1)
            while (index >= 0) {
            JR.aset(this$platformToGameKeyMapping, index, JR.get(this$gameKeyFactory, "NONE"))
                index <- JR.i32(index - 1)
            }
        }
}
JR.defineMethod(InputToGameKeyMapping.jclass, "jm_clear_0", InputToGameKeyMapping.jvm_clear_0)

InputToGameKeyMapping.jvm_removeAll_0 <- function(this) {
        JR.sendSuper(InputToGameKeyMapping.jclass, this, "jm_removeAll_0")
        JR.send(this, "jm_clear_0")
}
JR.defineMethod(InputToGameKeyMapping.jclass, "jm_removeAll_0", InputToGameKeyMapping.jvm_removeAll_0)

InputToGameKeyMapping.jvm_addMapping_1 <- function(this, inputToGameKeyMapping) {
        {
            index <- JR.i32(JR.send(inputToGameKeyMapping, "jm_getMaxMappable_0") - 1)
            while (index >= 0) {
            input <- JR.send(inputToGameKeyMapping, "jm_getInstance_1", index)
            if (!JR.same(input, JR.get(this$gameKeyFactory, "NONE"))) {
                JR.send(this, "jm_addAll_2", input, JR.send(inputToGameKeyMapping, "jm_getMappedInput_1", input))
            }
                index <- JR.i32(index - 1)
            }
        }
}
JR.defineMethod(InputToGameKeyMapping.jclass, "jm_addMapping_1", InputToGameKeyMapping.jvm_addMapping_1)

InputToGameKeyMapping.jvm_addAll_2 <- function(this, input, list) {
        {
            index <- JR.i32(JR.send(list, "jm_size_0") - 1)
            while (index >= 0) {
            mappedToInput <- JR.aget(JR.get(list, "objectArray"), index)
            JR.send(this, "jm_add_2", input, mappedToInput)
                index <- JR.i32(index - 1)
            }
        }
}
JR.defineMethod(InputToGameKeyMapping.jclass, "jm_addAll_2", InputToGameKeyMapping.jvm_addAll_2)

InputToGameKeyMapping.jvm_add_2 <- function(this, input, mappedToInput) {
        JR.sendSuper(InputToGameKeyMapping.jclass, this, "jm_add_2", input, mappedToInput)
        JR.send(this, "jm_set_2", input, mappedToInput)
}
JR.defineMethod(InputToGameKeyMapping.jclass, "jm_add_2", InputToGameKeyMapping.jvm_add_2)

InputToGameKeyMapping.jvm_remove_2 <- function(this, input, mappedToInput) {
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.get(CommonLabels.jm_getInstance_0(), "START_LABEL")), "jm_append_1", JR.send(StringUtil.jm_getInstance_0(), "jm_toString_1", input)), "jm_append_1", " == "), "jm_append_1", JR.send(StringUtil.jm_getInstance_0(), "jm_toString_1", mappedToInput))), this, "InputToGameKeyMapping::remove")
        JR.sendSuper(InputToGameKeyMapping.jclass, this, "jm_remove_2", input, mappedToInput)
        JR.send(this, "jm_set_2", input, JR.get(this$gameKeyFactory, "NONE"))
}
JR.defineMethod(InputToGameKeyMapping.jclass, "jm_remove_2", InputToGameKeyMapping.jvm_remove_2)

InputToGameKeyMapping.jvm_set_2 <- function(this, input, mappedToInput) {
        id <- JR.send(mappedToInput, "jm_getId_0")
        if (id >= 0 && id < JR.alength(this$platformToGameKeyMapping)) {
            JR.aset(this$platformToGameKeyMapping, id, input)
        }
}
JR.defineMethod(InputToGameKeyMapping.jclass, "jm_set_2", InputToGameKeyMapping.jvm_set_2)

InputToGameKeyMapping.jvm_getMaxMappable_0 <- function(this) {
        return(JR.alength(this$platformToGameKeyMapping))
}
JR.defineMethod(InputToGameKeyMapping.jclass, "jm_getMaxMappable_0", InputToGameKeyMapping.jvm_getMaxMappable_0)

InputToGameKeyMapping.jvm_getReverseInstance_1 <- function(this, id) {
        list <- BasicArrayListD.jnew_0()
        inputFactory <- InputFactory.jm_getInstance_0()
        {
            index <- 0
            while (index < JR.alength(this$platformToGameKeyMapping)) {
            if (JR.send(JR.aget(this$platformToGameKeyMapping, index), "jm_getId_0") == id) {
                input <- JR.send(inputFactory, "jm_getInstanceById_1", index)
                if (!is.null(input)) {
                    JR.send(list, "jm_add_1", input)
                }
            }
                index <- JR.i32(index + 1)
            }
        }
        return(list)
}
JR.defineMethod(InputToGameKeyMapping.jclass, "jm_getReverseInstance_1", InputToGameKeyMapping.jvm_getReverseInstance_1)

InputToGameKeyMapping.jvm_initGameKey_2 <- function(this, canvas, gameKey) {
        key <- JR.send(canvas, "jm_getKeyCode_1", JR.send(gameKey, "jm_getId_0"))
        if (key < 0 && JR.i32(-key) < JR.alength(this$negativePlatformToGameKeyMapping)) {
            JR.aset(this$negativePlatformToGameKeyMapping, JR.i32(-key), gameKey)
        } else if (key > 0) {
            if (JR.same(JR.aget(this$platformToGameKeyMapping, key), JR.get(this$gameKeyFactory, "NONE"))) {
                JR.aset(this$platformToGameKeyMapping, key, gameKey)
            }
        } else {
            PreLogUtil.jm_putOE_4(JR.toString(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.toString(gameKey)), "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "COLON_SEP")), "jm_appendint_1", key)), this, JR.get(this$commonStrings, "INIT"), Exception.jnew_0())
        }
}
JR.defineMethod(InputToGameKeyMapping.jclass, "jm_initGameKey_2", InputToGameKeyMapping.jvm_initGameKey_2)

InputToGameKeyMapping.jvm_getSmallestCanvasGameKeyCode_1 <- function(this, canvas) {
        nextKey <- 0
        smallestKey <- 0
        {
            index <- JR.alength(this$mappedGameKeys)
            while ({ jvalue <- JR.i32(index - 1); index <- jvalue; jvalue } >= 0) {
            nextKey <- JR.send(canvas, "jm_getKeyCode_1", JR.send(JR.aget(this$mappedGameKeys, index), "jm_getId_0"))
            if (nextKey < smallestKey) {
                smallestKey <- nextKey
            }
            }
        }
        return(smallestKey)
}
JR.defineMethod(InputToGameKeyMapping.jclass, "jm_getSmallestCanvasGameKeyCode_1", InputToGameKeyMapping.jvm_getSmallestCanvasGameKeyCode_1)

InputToGameKeyMapping.jvm_init_1 <- function(this, canvas) {
        jcaught1 <- tryCatch({
            negativePlatformToGameKeyMapping <- JR.newArray(NULL, 0)
            smallestKey <- JR.send(this, "jm_getSmallestCanvasGameKeyCode_1", canvas)
            if (smallestKey < 0) {
                smallestKey <- JR.i32(smallestKey - 1)
                if (smallestKey < JR.i32(-256)) {
                    smallestKey <- JR.i32(-256)
                }
                negativePlatformToGameKeyMapping <- JR.newArray(NULL, JR.i32(-smallestKey))
                {
                    index <- JR.alength(negativePlatformToGameKeyMapping)
                    while ({ jvalue <- JR.i32(index - 1); index <- jvalue; jvalue } >= 0) {
                    JR.aset(negativePlatformToGameKeyMapping, index, JR.get(this$gameKeyFactory, "NONE"))
                    }
                }
                this$negativePlatformToGameKeyMapping <- negativePlatformToGameKeyMapping
            }
            {
                index <- JR.alength(this$mappedGameKeys)
                while ({ jvalue <- JR.i32(index - 1); index <- jvalue; jvalue } >= 0) {
                JR.send(this, "jm_initGameKey_2", canvas, JR.aget(this$mappedGameKeys, index))
                }
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Throwable.jclass)) {
                t <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "INIT"), t)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(InputToGameKeyMapping.jclass, "jm_init_1", InputToGameKeyMapping.jvm_init_1)

InputToGameKeyMapping.jvm_getInstanceForCanvas_2 <- function(this, canvas, id) {
        if (id >= 0 && id < JR.alength(this$platformToGameKeyMapping)) {
            return(JR.aget(this$platformToGameKeyMapping, id))
        } else if (id < 0 && JR.i32(-id) < JR.alength(this$negativePlatformToGameKeyMapping)) {
            return(JR.aget(this$negativePlatformToGameKeyMapping, JR.i32(-id)))
        } else {
            return(JR.get(this$gameKeyFactory, "NONE"))
        }
}
JR.defineMethod(InputToGameKeyMapping.jclass, "jm_getInstanceForCanvas_2", InputToGameKeyMapping.jvm_getInstanceForCanvas_2)

InputToGameKeyMapping.jvm_getInstance_1 <- function(this, id) {
        if (id >= 0 && id < JR.alength(this$platformToGameKeyMapping)) {
            return(JR.aget(this$platformToGameKeyMapping, id))
        } else if (id < 0 && JR.i32(-id) < JR.alength(this$negativePlatformToGameKeyMapping)) {
            return(JR.aget(this$negativePlatformToGameKeyMapping, JR.i32(-id)))
        } else {
            return(JR.get(this$gameKeyFactory, "NONE"))
        }
}
JR.defineMethod(InputToGameKeyMapping.jclass, "jm_getInstance_1", InputToGameKeyMapping.jvm_getInstance_1)



