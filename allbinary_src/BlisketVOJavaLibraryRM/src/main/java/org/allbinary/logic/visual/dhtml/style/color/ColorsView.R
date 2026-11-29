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
# package org.allbinary.logic.visual.dhtml.style.color

ColorsView.jclass <- JR.newClass("ColorsView", function() JObject.jclass, function() list(DomNodeInterface.jclass),
    list(commonPhoneStrings = NULL, HEXRADIX = 0, MAX = 0, delta = 0), FALSE)
ColorsView.jclinitDone <- FALSE
ColorsView.jclinit <- function() {
    if (!ColorsView.jclinitDone) {
        ColorsView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ColorsView.jfields <- function(this) {
    this$commonPhoneStrings <- CommonPhoneStrings.jm_getInstance_0()
    this$HEXRADIX <- 16
    this$MAX <- 255
    this$delta <- 20
    invisible(NULL)
}

ColorsView.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ColorsView.jfields(this)
    invisible(this)
}
ColorsView.jnew_0 <- function() { this <- JR.newObject(ColorsView.jclass); ColorsView.jinit_0(this); this }

ColorsView.jvm_getColorNode_4 <- function(this, document, redIndex, greenIndex, blueIndex) {
        hexColorStringBuffer <- StringMaker.jnew_0()
        if (redIndex < this$HEXRADIX) {
            JR.send(hexColorStringBuffer, "jm_append_1", JR.get(this$commonPhoneStrings, "ZERO"))
        }
        JR.send(hexColorStringBuffer, "jm_append_1", Integer.jm_toString_2(redIndex, this$HEXRADIX))
        if (greenIndex < this$HEXRADIX) {
            JR.send(hexColorStringBuffer, "jm_append_1", JR.get(this$commonPhoneStrings, "ZERO"))
        }
        JR.send(hexColorStringBuffer, "jm_append_1", Integer.jm_toString_2(greenIndex, this$HEXRADIX))
        if (blueIndex < this$HEXRADIX) {
            JR.send(hexColorStringBuffer, "jm_append_1", JR.get(this$commonPhoneStrings, "ZERO"))
        }
        JR.send(hexColorStringBuffer, "jm_append_1", Integer.jm_toString_2(blueIndex, this$HEXRADIX))
        colorNode <- ModDomHelper.jm_createNameValueNodes_3(document, JR.get(ColorData.jm_getInstance_0(), "NAME"), JR.toString(hexColorStringBuffer))
        return(colorNode)
}
JR.defineMethod(ColorsView.jclass, "jm_getColorNode_4", ColorsView.jvm_getColorNode_4)

ColorsView.jvm_toXmlNode_1 <- function(this, document) {
        node <- ModDomHelper.jm_createNameValueNodes_3(document, JR.get(ColorsData.jm_getInstance_0(), "NAME"), "RGB Colors In Hex")
        blackNode <- ModDomHelper.jm_createNameValueNodes_3(document, JR.get(ColorData.jm_getInstance_0(), "NAME"), "000000")
        JR.send(node, "jm_appendChild_1", blackNode)
        {
            index <- 0
            while (index < this$MAX) {
            hexColorStringBuffer <- StringMaker.jnew_0()
            if (index < this$HEXRADIX) {
                JR.send(hexColorStringBuffer, "jm_append_1", JR.get(this$commonPhoneStrings, "ZERO"))
            }
            JR.send(hexColorStringBuffer, "jm_append_1", Integer.jm_toString_2(index, this$HEXRADIX))
            if (index < this$HEXRADIX) {
                JR.send(hexColorStringBuffer, "jm_append_1", JR.get(this$commonPhoneStrings, "ZERO"))
            }
            JR.send(hexColorStringBuffer, "jm_append_1", Integer.jm_toString_2(index, this$HEXRADIX))
            if (index < this$HEXRADIX) {
                JR.send(hexColorStringBuffer, "jm_append_1", JR.get(this$commonPhoneStrings, "ZERO"))
            }
            JR.send(hexColorStringBuffer, "jm_append_1", Integer.jm_toString_2(index, this$HEXRADIX))
            colorNode <- ModDomHelper.jm_createNameValueNodes_3(document, JR.get(ColorData.jm_getInstance_0(), "NAME"), JR.toString(hexColorStringBuffer))
            JR.send(node, "jm_appendChild_1", colorNode)
                index <- JR.i32(index + (this$delta))
            }
        }
        whiteNode <- ModDomHelper.jm_createNameValueNodes_3(document, JR.get(ColorData.jm_getInstance_0(), "NAME"), "FFFFFF")
        JR.send(node, "jm_appendChild_1", whiteNode)
        {
            blueIndex <- JR.idiv(this$MAX, 2)
            while (blueIndex < this$MAX) {
            {
                greenIndex <- 0
                while (greenIndex < JR.idiv(this$MAX, 2)) {
                {
                    redIndex <- 0
                    while (redIndex < JR.idiv(this$MAX, 2)) {
                    JR.send(node, "jm_appendChild_1", JR.send(this, "jm_getColorNode_4", document, redIndex, greenIndex, blueIndex))
                        redIndex <- JR.i32(redIndex + (this$delta))
                    }
                }
                    greenIndex <- JR.i32(greenIndex + (this$delta))
                }
            }
                blueIndex <- JR.i32(blueIndex + (this$delta))
            }
        }
        {
            redIndex <- JR.idiv(this$MAX, 2)
            while (redIndex < this$MAX) {
            {
                greenIndex <- 0
                while (greenIndex < JR.idiv(this$MAX, 2)) {
                {
                    blueIndex <- 0
                    while (blueIndex < JR.idiv(this$MAX, 2)) {
                    JR.send(node, "jm_appendChild_1", JR.send(this, "jm_getColorNode_4", document, redIndex, greenIndex, blueIndex))
                        blueIndex <- JR.i32(blueIndex + (this$delta))
                    }
                }
                    greenIndex <- JR.i32(greenIndex + (this$delta))
                }
            }
                redIndex <- JR.i32(redIndex + (this$delta))
            }
        }
        {
            greenIndex <- JR.idiv(this$MAX, 2)
            while (greenIndex < this$MAX) {
            {
                redIndex <- 0
                while (redIndex < JR.idiv(this$MAX, 2)) {
                {
                    blueIndex <- 0
                    while (blueIndex < JR.idiv(this$MAX, 2)) {
                    JR.send(node, "jm_appendChild_1", JR.send(this, "jm_getColorNode_4", document, redIndex, greenIndex, blueIndex))
                        blueIndex <- JR.i32(blueIndex + (this$delta))
                    }
                }
                    redIndex <- JR.i32(redIndex + (this$delta))
                }
            }
                greenIndex <- JR.i32(greenIndex + (this$delta))
            }
        }
        {
            greenIndex <- 0
            while (greenIndex < this$MAX) {
            {
                redIndex <- 0
                while (redIndex < this$MAX) {
                {
                    blueIndex <- 0
                    while (blueIndex < this$MAX) {
                    JR.send(node, "jm_appendChild_1", JR.send(this, "jm_getColorNode_4", document, redIndex, greenIndex, blueIndex))
                        blueIndex <- JR.i32(blueIndex + (JR.imul(2, this$delta)))
                    }
                }
                    redIndex <- JR.i32(redIndex + (JR.imul(2, this$delta)))
                }
            }
                greenIndex <- JR.i32(greenIndex + (JR.imul(2, this$delta)))
            }
        }
        return(node)
}
JR.defineMethod(ColorsView.jclass, "jm_toXmlNode_1", ColorsView.jvm_toXmlNode_1)



