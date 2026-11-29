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
# package org.allbinary.input.automation.actions.script.condition.processors.input

KeyboardActionScriptInput.jclass <- JR.newClass("KeyboardActionScriptInput", function() BasicProfileActionScriptInput.jclass, function() list(KeyboardActionScriptInputInterface.jclass),
    list(logUtil = NULL, keyArray = NULL, keyboardActionScriptInputJPanel = NULL, press = FALSE, release = FALSE, delayBetweenKeys = 0), FALSE)
KeyboardActionScriptInput.jcell_NAME <- NULL
KeyboardActionScriptInput.jclinitDone <- FALSE
KeyboardActionScriptInput.jclinit <- function() {
    if (!KeyboardActionScriptInput.jclinitDone) {
        KeyboardActionScriptInput.jclinitDone <<- TRUE
        KeyboardActionScriptInput.jcell_NAME <<- "Keyboard"
    }
    invisible(NULL)
}
KeyboardActionScriptInput.jstatic_NAME <- function() { KeyboardActionScriptInput.jclinit(); KeyboardActionScriptInput.jcell_NAME }
KeyboardActionScriptInput.jsetstatic_NAME <- function(jvalue) { KeyboardActionScriptInput.jclinit(); KeyboardActionScriptInput.jcell_NAME <<- jvalue; invisible(jvalue) }

KeyboardActionScriptInput.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$keyArray <- JR.arrayOf(list(), KeySingletonFactory.jm_getInstance_1(KeyEvent.jstatic_VK_0()))
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

KeyboardActionScriptInput.jinit_1 <- function(this, node) {
        BasicProfileActionScriptInput.jinit_2(this, KeyboardActionScriptInput.jstatic_NAME(), node)
        KeyboardActionScriptInput.jfields(this)
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
        actionNode <- DomSearchHelper.jm_getNode_2(KeyboardActionScriptInputData.jstatic_NAME(), JR.send(node, "jm_getChildNodes_0"))
        if (!is.null(actionNode)) {
            nodeList <- JR.send(actionNode, "jm_getChildNodes_0")
            vector <- BasicArrayListD.jnew_0()
            {
                index <- 0
                while (index < JR.send(nodeList, "jm_getLength_0")) {
                childNode <- JR.send(nodeList, "jm_item_1", index)
                if (JR.send(JR.send(childNode, "jm_getNodeName_0"), "jm_startsWith_1", KeyboardActionScriptInputData.jstatic_KEY())) {
                    keyString <- DomNodeHelper.jm_getTextNodeValue_1(childNode)
                    JR.send(vector, "jm_add_1", Integer.jm_valueOf_1(keyString))
                } else if (JR.send(JR.send(childNode, "jm_getNodeName_0"), "jm_compareTo_1", KeyboardActionScriptInputData.jstatic_DELAY_BETWEEN_KEYS()) == 0) {
                    time <- DomNodeHelper.jm_getTextNodeValue_1(childNode)
                    JR.send(this, "jm_setDelayBetweenKeys_1", JR.send(Integer.jm_valueOf_1(time), "jm_intValue_0"))
                } else if (JR.send(JR.send(childNode, "jm_getNodeName_0"), "jm_compareTo_1", KeyboardActionScriptInputData.jstatic_PRESS()) == 0) {
                    value <- DomNodeHelper.jm_getTextNodeValue_1(childNode)
                    JR.send(this, "jm_setPress_1", Boolean.jm_valueOf_1(value))
                } else if (JR.send(JR.send(childNode, "jm_getNodeName_0"), "jm_compareTo_1", KeyboardActionScriptInputData.jstatic_RELEASE()) == 0) {
                    value <- DomNodeHelper.jm_getTextNodeValue_1(childNode)
                    JR.send(this, "jm_setRelease_1", Boolean.jm_valueOf_1(value))
                } else {
                    JR.throw(Exception.jnew_1("Action Script Input Unknown Node"))
                }
                    index <- JR.i32(index + 1)
                }
            }
            JR.send(this, "jm_setKeyArray_1", JR.send(vector, "jm_toArrayType_1", JR.newArray(NULL, JR.send(vector, "jm_size_0"))))
        } else {
            JR.throw(Exception.jnew_1("Action Script Input Node Null"))
        }
        JR.send(this, "jm_setAllowsChildren_1", FALSE)
        if (!JR.send(this, "jm_isPress_0") && !JR.send(this, "jm_isRelease_0")) {
            JR.send(this, "jm_setNormal_0")
        }
        this$keyboardActionScriptInputJPanel <- KeyboardActionScriptInputJPanel.jnew_1(this)
    invisible(this)
}
KeyboardActionScriptInput.jnew_1 <- function(jp1) { this <- JR.newObject(KeyboardActionScriptInput.jclass); KeyboardActionScriptInput.jinit_1(this, jp1); this }

KeyboardActionScriptInput.jinit_0 <- function(this) {
        BasicProfileActionScriptInput.jinit_1(this, KeyboardActionScriptInput.jstatic_NAME())
        KeyboardActionScriptInput.jfields(this)
        if (!JR.send(this, "jm_isPress_0") && !JR.send(this, "jm_isRelease_0")) {
            JR.send(this, "jm_setNormal_0")
        }
        JR.send(this, "jm_setAllowsChildren_1", FALSE)
        JR.send(this, "jm_setTime_1", 120)
        this$keyboardActionScriptInputJPanel <- KeyboardActionScriptInputJPanel.jnew_1(this)
    invisible(this)
}
KeyboardActionScriptInput.jnew_0 <- function() { this <- JR.newObject(KeyboardActionScriptInput.jclass); KeyboardActionScriptInput.jinit_0(this); this }

KeyboardActionScriptInput.jvm_getDelayBetweenKeys_0 <- function(this) {
        return(this$delayBetweenKeys)
}
JR.defineMethod(KeyboardActionScriptInput.jclass, "jm_getDelayBetweenKeys_0", KeyboardActionScriptInput.jvm_getDelayBetweenKeys_0)

KeyboardActionScriptInput.jvm_setDelayBetweenKeys_1 <- function(this, delayBetweenKeys) {
        this$delayBetweenKeys <- delayBetweenKeys
}
JR.defineMethod(KeyboardActionScriptInput.jclass, "jm_setDelayBetweenKeys_1", KeyboardActionScriptInput.jvm_setDelayBetweenKeys_1)

KeyboardActionScriptInput.jvm_isPress_0 <- function(this) {
        return(this$press)
}
JR.defineMethod(KeyboardActionScriptInput.jclass, "jm_isPress_0", KeyboardActionScriptInput.jvm_isPress_0)

KeyboardActionScriptInput.jvm_setPress_1 <- function(this, press) {
        this$press <- press
}
JR.defineMethod(KeyboardActionScriptInput.jclass, "jm_setPress_1", KeyboardActionScriptInput.jvm_setPress_1)

KeyboardActionScriptInput.jvm_isRelease_0 <- function(this) {
        return(this$release)
}
JR.defineMethod(KeyboardActionScriptInput.jclass, "jm_isRelease_0", KeyboardActionScriptInput.jvm_isRelease_0)

KeyboardActionScriptInput.jvm_setRelease_1 <- function(this, release) {
        this$release <- release
}
JR.defineMethod(KeyboardActionScriptInput.jclass, "jm_setRelease_1", KeyboardActionScriptInput.jvm_setRelease_1)

KeyboardActionScriptInput.jvm_isNormal_0 <- function(this) {
        return(JR.send(this, "jm_isRelease_0") && JR.send(this, "jm_isPress_0"))
}
JR.defineMethod(KeyboardActionScriptInput.jclass, "jm_isNormal_0", KeyboardActionScriptInput.jvm_isNormal_0)

KeyboardActionScriptInput.jvm_setNormal_0 <- function(this) {
        JR.send(this, "jm_setPress_1", TRUE)
        JR.send(this, "jm_setRelease_1", TRUE)
}
JR.defineMethod(KeyboardActionScriptInput.jclass, "jm_setNormal_0", KeyboardActionScriptInput.jvm_setNormal_0)

KeyboardActionScriptInput.jvm_getKeyArray_0 <- function(this) {
        return(this$keyArray)
}
JR.defineMethod(KeyboardActionScriptInput.jclass, "jm_getKeyArray_0", KeyboardActionScriptInput.jvm_getKeyArray_0)

KeyboardActionScriptInput.jvm_setKeyArray_1 <- function(this, keyArray) {
        if (!is.null(keyArray)) {
            JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(JR.get(CommonLabels.jm_getInstance_0(), "START")), JR.str(JR.alength(keyArray))), this, "setKeyArray")
        }
        this$keyArray <- keyArray
}
JR.defineMethod(KeyboardActionScriptInput.jclass, "jm_setKeyArray_1", KeyboardActionScriptInput.jvm_setKeyArray_1)

KeyboardActionScriptInput.jvm_showDialog_0 <- function(this) {
        JR.send(JR.send(this$keyboardActionScriptInputJPanel, "jm_getKeyActionJDialog_0"), "jm_setVisible_1", TRUE)
}
JR.defineMethod(KeyboardActionScriptInput.jclass, "jm_showDialog_0", KeyboardActionScriptInput.jvm_showDialog_0)

KeyboardActionScriptInput.jvm_getText_0 <- function(this) {
        return(JR.send(this, "jm_getText_1", JR.send(this, "jm_getKeyArray_0")))
}
JR.defineMethod(KeyboardActionScriptInput.jclass, "jm_getText_0", KeyboardActionScriptInput.jvm_getText_0)

KeyboardActionScriptInput.jvm_setText_1 <- function(this, text) {
        JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(JR.get(CommonLabels.jm_getInstance_0(), "START")), JR.str(text)), this, "setText")
        integerArray <- JR.send(this, "jm_integerArrayValue_1", text)
        JR.send(this, "jm_setKeyArray_1", integerArray)
}
JR.defineMethod(KeyboardActionScriptInput.jclass, "jm_setText_1", KeyboardActionScriptInput.jvm_setText_1)

KeyboardActionScriptInput.jm_getText_1 <- function(integerArray) {
        index <- 0
        stringBuffer <- StringMaker.jnew_0()
        while (index < JR.alength(integerArray)) {
            nextInteger <- JR.aget(integerArray, index)
            if (KeyUtil.jm_isNormallyDisplayed_1(nextInteger)) {
                JR.send(stringBuffer, "jm_append_1", KeyEvent.jm_getKeyText_1(nextInteger))
            } else {
                JR.send(stringBuffer, "jm_append_1", JR.concat(JR.str(JR.concat("&#", JR.str(nextInteger))), ";"))
            }
            index <- JR.i32(index + 1)
        }
        return(JR.toString(stringBuffer))
}

KeyboardActionScriptInput.jvm_integerArrayValue_1 <- function(this, text) {
        JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(JR.get(CommonLabels.jm_getInstance_0(), "START")), JR.str(text)), this, "integerArrayValue")
        vector <- BasicArrayListD.jnew_0()
        index <- 0
        while (index < JR.length(text)) {
            aChar <- JR.charAt(text, index)
            if (aChar == utf8ToInt("&")) {
                if (JR.charAt(text, JR.i32(index + 1)) == utf8ToInt("#")) {
                    endIndex <- JR.indexOf(text, utf8ToInt(";"), JR.i32(index + 1))
                    if (endIndex != JR.i32(-1)) {
                        nextCharString <- JR.substring(text, JR.i32(index + 2), endIndex)
                        JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(JR.concat(JR.str(JR.get(CommonLabels.jm_getInstance_0(), "NEXT")), " Char String: ")), JR.str(nextCharString)), this, "integerArrayValue")
                        JR.send(vector, "jm_add_1", Integer.jm_valueOf_1(JR.substring(nextCharString, index, JR.length(nextCharString))))
                        index <- JR.i32(JR.i32(index + JR.length(nextCharString)) + 3)
                        next
                    }
                }
            }
            JR.send(vector, "jm_add_1", JR.send(KeySingletonFactory.jm_getHashtable_0(), "jm_get_1", JR.charString(aChar)))
            index <- JR.i32(index + 1)
        }
        integerArray <- JR.send(vector, "jm_toArrayType_1", JR.newArray(NULL, JR.send(vector, "jm_size_0")))
        return(integerArray)
}
JR.defineMethod(KeyboardActionScriptInput.jclass, "jm_integerArrayValue_1", KeyboardActionScriptInput.jvm_integerArrayValue_1)

KeyboardActionScriptInput.jvm_toHashMap_0 <- function(this) {
        hashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        {
            index <- 0
            while (index < JR.alength(JR.send(this, "jm_getKeyArray_0"))) {
            JR.send(hashMap, "jm_put_2", JR.concat(JR.str(KeyboardActionScriptInputData.jstatic_KEY()), JR.str(index)), JR.str(JR.aget(JR.send(this, "jm_getKeyArray_0"), index)))
                index <- JR.i32(index + 1)
            }
        }
        JR.send(hashMap, "jm_put_2", KeyboardActionScriptInputData.jstatic_DELAY_BETWEEN_KEYS(), JR.str(JR.send(this, "jm_getDelayBetweenKeys_0")))
        JR.send(hashMap, "jm_put_2", KeyboardActionScriptInputData.jstatic_PRESS(), JR.boolean(JR.send(this, "jm_isPress_0")))
        JR.send(hashMap, "jm_put_2", KeyboardActionScriptInputData.jstatic_RELEASE(), JR.boolean(JR.send(this, "jm_isRelease_0")))
        JR.send(this$logUtil, "jm_putF_3", JR.concat("HashMap: ", JR.str(JR.toString(hashMap))), this, "toHashMap()")
        return(hashMap)
}
JR.defineMethod(KeyboardActionScriptInput.jclass, "jm_toHashMap_0", KeyboardActionScriptInput.jvm_toHashMap_0)

KeyboardActionScriptInput.jvm_toXmlNode_1 <- function(this, document) {
        node <- JR.sendSuper(KeyboardActionScriptInput.jclass, this, "jm_toXmlNode_1", document)
        JR.send(node, "jm_appendChild_1", ModDomHelper.jm_createNodeWithValueNodes_3(document, KeyboardActionScriptInputData.jstatic_NAME(), JR.send(this, "jm_toHashMap_0")))
        return(node)
}
JR.defineMethod(KeyboardActionScriptInput.jclass, "jm_toXmlNode_1", KeyboardActionScriptInput.jvm_toXmlNode_1)

KeyboardActionScriptInput.jvm_process_1 <- function(this, frame) {
        KeyboardInputAutomationProcessor.jm_process_1(this)
}
JR.defineMethod(KeyboardActionScriptInput.jclass, "jm_process_1", KeyboardActionScriptInput.jvm_process_1)

KeyboardActionScriptInput.jvm_log_0 <- function(this) {
        JR.send(this$logUtil, "jm_putF_3", JR.send(this, "jm_toString_0"), this, "log")
}
JR.defineMethod(KeyboardActionScriptInput.jclass, "jm_log_0", KeyboardActionScriptInput.jvm_log_0)

KeyboardActionScriptInput.jvm_toString_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", JR.sendSuper(KeyboardActionScriptInput.jclass, this, "jm_toString_0"))
        JR.send(stringBuffer, "jm_append_1", " Text: ")
        JR.send(stringBuffer, "jm_append_1", JR.send(this, "jm_getText_0"))
        JR.send(stringBuffer, "jm_append_1", " isPress: ")
        JR.send(stringBuffer, "jm_appendboolean_1", JR.send(this, "jm_isPress_0"))
        JR.send(stringBuffer, "jm_append_1", " isRelease: ")
        JR.send(stringBuffer, "jm_appendboolean_1", JR.send(this, "jm_isRelease_0"))
        JR.send(stringBuffer, "jm_append_1", " Between Key Delay: ")
        JR.send(stringBuffer, "jm_appendint_1", JR.send(this, "jm_getDelayBetweenKeys_0"))
        return(JR.toString(stringBuffer))
}
JR.defineMethod(KeyboardActionScriptInput.jclass, "jm_toString_0", KeyboardActionScriptInput.jvm_toString_0)



