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
# package org.allbinary.graphics.color

BasicColorFactory.jclass <- JR.newClass("BasicColorFactory", function() JObject.jclass, function() list(),
    list(NULL_COLOR = NULL, TAN = NULL, SKIN_PINK = NULL, RED = NULL, LIGHT_RED = NULL, DARK_GREEN = NULL, GREEN = NULL, LIGHT_GREEN = NULL, PURPLE = NULL, BLUE = NULL, LIGHT_BLUE = NULL, VERY_LIGHT_BLUE = NULL, PUCE = NULL, AQUA = NULL, YELLOW = NULL, PINK = NULL, BLACK = NULL, GREY = NULL, LIGHT_GREY = NULL, DARK_GREY = NULL, ORANGE = NULL, BROWN = NULL, WHITE = NULL, TRANSPARENT_COLOR = NULL, TRANSPARENT_GREY = NULL, TRANSPARENT_BLACK = NULL, TRANSPARENT_RED = NULL, CLEAR_COLOR = NULL, BORDER_COLOR = NULL), FALSE)
BasicColorFactory.jcell_instance <- NULL
BasicColorFactory.jclinitDone <- FALSE
BasicColorFactory.jclinit <- function() {
    if (!BasicColorFactory.jclinitDone) {
        BasicColorFactory.jclinitDone <<- TRUE
        BasicColorFactory.jcell_instance <<- BasicColorFactory.jnew_0()
    }
    invisible(NULL)
}
BasicColorFactory.jstatic_instance <- function() { BasicColorFactory.jclinit(); BasicColorFactory.jcell_instance }
BasicColorFactory.jsetstatic_instance <- function(jvalue) { BasicColorFactory.jclinit(); BasicColorFactory.jcell_instance <<- jvalue; invisible(jvalue) }

BasicColorFactory.jfields <- function(this) {
    this$NULL_COLOR <- JR.send(this, "jm_createInstanceARGB_5", 255, 255, 255, 255, "null color")
    this$TAN <- JR.send(this, "jm_createInstance_1", 0xE9D8B5)
    this$SKIN_PINK <- JR.send(this, "jm_createInstance_1", 0xFDCECE)
    this$RED <- JR.send(this, "jm_createInstanceAN_3", JR.get(BasicColorUtil.jm_getInstance_0(), "ALPHA"), 0xFF0000, "red")
    this$LIGHT_RED <- JR.send(this, "jm_createInstanceAN_3", JR.get(BasicColorUtil.jm_getInstance_0(), "ALPHA"), 0xFFA0A0, "light red")
    this$DARK_GREEN <- JR.send(this, "jm_createInstance_1", 0x00FF00)
    this$GREEN <- JR.send(this, "jm_createInstanceAN_3", JR.get(BasicColorUtil.jm_getInstance_0(), "ALPHA"), 0x00DD00, "green")
    this$LIGHT_GREEN <- JR.send(this, "jm_createInstance_1", 0x007700)
    this$PURPLE <- JR.send(this, "jm_createInstanceAN_3", JR.get(BasicColorUtil.jm_getInstance_0(), "ALPHA"), 0x400040, "purple")
    this$BLUE <- JR.send(this, "jm_createInstanceAN_3", JR.get(BasicColorUtil.jm_getInstance_0(), "ALPHA"), 0x0000FF, "blue")
    this$LIGHT_BLUE <- JR.send(this, "jm_createInstance_1", 0x00aaff)
    this$VERY_LIGHT_BLUE <- JR.send(this, "jm_createInstance_1", 0x000033)
    this$PUCE <- JR.send(this, "jm_createInstance_1", 0xFF00AA)
    this$AQUA <- JR.send(this, "jm_createInstance_1", 0x00FFFF)
    this$YELLOW <- JR.send(this, "jm_createInstanceAN_3", JR.get(BasicColorUtil.jm_getInstance_0(), "ALPHA"), 0xFFFF00, "yellow")
    this$PINK <- JR.send(this, "jm_createInstance_1", 0xFF00FF)
    this$BLACK <- JR.send(this, "jm_createInstanceAN_3", JR.get(BasicColorUtil.jm_getInstance_0(), "ALPHA"), 0x000000, "black")
    this$GREY <- JR.send(this, "jm_createInstanceAN_3", JR.get(BasicColorUtil.jm_getInstance_0(), "ALPHA"), 0xAAAAAA, "grey")
    this$LIGHT_GREY <- JR.send(this, "jm_createInstance_1", 0xC0C0C0)
    this$DARK_GREY <- JR.send(this, "jm_createInstance_1", 0x404040)
    this$ORANGE <- JR.send(this, "jm_createInstance_1", 0xe07718)
    this$BROWN <- JR.send(this, "jm_createInstance_1", 0x956B00)
    this$WHITE <- JR.send(this, "jm_createInstance_1", 0xFFFFFF)
    this$TRANSPARENT_COLOR <- JR.send(this, "jm_createInstanceAN_3", 0x00000000, 0x000000, JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
    this$TRANSPARENT_GREY <- JR.send(this, "jm_createInstanceAN_3", 0x52000000, 0xECECEC, JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
    this$TRANSPARENT_BLACK <- JR.send(this, "jm_createInstanceAN_3", 0x52000000, 0x000000, JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
    this$TRANSPARENT_RED <- JR.send(this, "jm_createInstanceAN_3", 0x52000000, 0xFF0000, JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
    this$CLEAR_COLOR <- this$BLACK
    this$BORDER_COLOR <- this$WHITE
    invisible(NULL)
}
BasicColorFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    BasicColorFactory.jfields(this)
    invisible(this)
}
BasicColorFactory.jnew_0 <- function() { this <- JR.newObject(BasicColorFactory.jclass); BasicColorFactory.jinit_0(this); this }

BasicColorFactory.jm_getInstance_0 <- function() {
        return(BasicColorFactory.jstatic_instance())
}

BasicColorFactory.jvm_createInstance_1 <- function(this, value) {
        return(BasicColor.jnew_3(JR.get(BasicColorUtil.jm_getInstance_0(), "ALPHA"), value, JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")))
}
JR.defineMethod(BasicColorFactory.jclass, "jm_createInstance_1", BasicColorFactory.jvm_createInstance_1)

BasicColorFactory.jvm_createInstanceA_2 <- function(this, alphaValue, value) {
        return(BasicColor.jnew_3(alphaValue, value, JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")))
}
JR.defineMethod(BasicColorFactory.jclass, "jm_createInstanceA_2", BasicColorFactory.jvm_createInstanceA_2)

BasicColorFactory.jvm_createInstanceAN_3 <- function(this, alphaValue, value, name) {
        return(BasicColor.jnew_3(alphaValue, value, name))
}
JR.defineMethod(BasicColorFactory.jclass, "jm_createInstanceAN_3", BasicColorFactory.jvm_createInstanceAN_3)

BasicColorFactory.jvm_createInstanceARGB_5 <- function(this, alphaValue, r, g, b, name) {
        ALPHA_MASK <- JR.i32(0xFF000000)
        return(BasicColor.jnew_3(alphaValue, JR.i32(JR.i32(JR.i32((JR.band((JR.shl(alphaValue, 24)), ALPHA_MASK)) + (JR.band((JR.shl(r, 16)), 0x00FF0000))) + (JR.band((JR.shl(g, 8)), 0x0000FF00))) + (JR.band(b, 0x000000FF))), JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")))
}
JR.defineMethod(BasicColorFactory.jclass, "jm_createInstanceARGB_5", BasicColorFactory.jvm_createInstanceARGB_5)



