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
# package org.allbinary.game.configuration

GameConfiguration.jclass <- JR.newClass("GameConfiguration", function() JObject.jclass, function() list(),
    list(name = NULL, defaultValue = NULL, value = NULL, minValue = NULL, maxValue = NULL, modifiable = NULL), FALSE)
GameConfiguration.jcell_MIN_VALUE <- NULL
GameConfiguration.jclinitDone <- FALSE
GameConfiguration.jclinit <- function() {
    if (!GameConfiguration.jclinitDone) {
        GameConfiguration.jclinitDone <<- TRUE
        GameConfiguration.jcell_MIN_VALUE <<- Integer.jstatic_MIN_VALUE()
    }
    invisible(NULL)
}
GameConfiguration.jstatic_MIN_VALUE <- function() { GameConfiguration.jclinit(); GameConfiguration.jcell_MIN_VALUE }
GameConfiguration.jsetstatic_MIN_VALUE <- function(jvalue) { GameConfiguration.jclinit(); GameConfiguration.jcell_MIN_VALUE <<- jvalue; invisible(jvalue) }

GameConfiguration.jfields <- function(this) {
    this$name <- JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")
    this$defaultValue <- JR.send(SmallIntegerSingletonFactory.jm_getInstance_0(), "jm_getAt_1", 0)
    this$value <- GameConfiguration.jstatic_MIN_VALUE()
    this$minValue <- this$defaultValue
    this$maxValue <- this$defaultValue
    this$modifiable <- JR.get(BooleanFactory.jm_getInstance_0(), "TRUE_")
    invisible(NULL)
}

GameConfiguration.jinit_4 <- function(this, name, defaultValue, minValue, maxValue) {
    JObject.jinit_0(this)
    GameConfiguration.jfields(this)
        JR.send(this, "jm_setName_1", name)
        JR.send(this, "jm_setDefaultValue_1", defaultValue)
        this$value <- JR.send(this, "jm_getDefaultValue_0")
        JR.send(this, "jm_setMinValue_1", minValue)
        JR.send(this, "jm_setMaxValue_1", maxValue)
        JR.send(JR.send(GameConfigurationSingleton.jm_getInstance_0(), "jm_getHashtable_0"), "jm_put_2", JR.send(this, "jm_getName_0"), this)
    invisible(this)
}
GameConfiguration.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(GameConfiguration.jclass); GameConfiguration.jinit_4(this, jp1, jp2, jp3, jp4); this }

GameConfiguration.jvm_setValue_1 <- function(this, value) {
        if (!JR.same(this$value, value)) {
            oldValue <- this$value
            this$value <- value
            JR.send(GameFeatureEventHandler.jm_getInstance_0(), "jm_fireEvent_1", GameFeatureEvent.jnew_2(this, JR.toString(JR.send(JR.send(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", this$name), "jm_append_1", " value: from: "), "jm_appendint_1", JR.send(oldValue, "jm_intValue_0")), "jm_append_1", " to "), "jm_appendint_1", JR.send(this$value, "jm_intValue_0")))))
        }
}
JR.defineMethod(GameConfiguration.jclass, "jm_setValue_1", GameConfiguration.jvm_setValue_1)

GameConfiguration.jvm_getValue_0 <- function(this) {
        return(this$value)
}
JR.defineMethod(GameConfiguration.jclass, "jm_getValue_0", GameConfiguration.jvm_getValue_0)

GameConfiguration.jvm_setMaxValue_1 <- function(this, maxValue) {
        this$maxValue <- maxValue
}
JR.defineMethod(GameConfiguration.jclass, "jm_setMaxValue_1", GameConfiguration.jvm_setMaxValue_1)

GameConfiguration.jvm_getMaxValue_0 <- function(this) {
        return(this$maxValue)
}
JR.defineMethod(GameConfiguration.jclass, "jm_getMaxValue_0", GameConfiguration.jvm_getMaxValue_0)

GameConfiguration.jvm_setMinValue_1 <- function(this, minValue) {
        this$minValue <- minValue
}
JR.defineMethod(GameConfiguration.jclass, "jm_setMinValue_1", GameConfiguration.jvm_setMinValue_1)

GameConfiguration.jvm_getMinValue_0 <- function(this) {
        return(this$minValue)
}
JR.defineMethod(GameConfiguration.jclass, "jm_getMinValue_0", GameConfiguration.jvm_getMinValue_0)

GameConfiguration.jvm_setName_1 <- function(this, name) {
        this$name <- name
}
JR.defineMethod(GameConfiguration.jclass, "jm_setName_1", GameConfiguration.jvm_setName_1)

GameConfiguration.jvm_getName_0 <- function(this) {
        return(this$name)
}
JR.defineMethod(GameConfiguration.jclass, "jm_getName_0", GameConfiguration.jvm_getName_0)

GameConfiguration.jvm_setDefaultValue_1 <- function(this, defaultValue) {
        this$defaultValue <- defaultValue
}
JR.defineMethod(GameConfiguration.jclass, "jm_setDefaultValue_1", GameConfiguration.jvm_setDefaultValue_1)

GameConfiguration.jvm_getDefaultValue_0 <- function(this) {
        return(this$defaultValue)
}
JR.defineMethod(GameConfiguration.jclass, "jm_getDefaultValue_0", GameConfiguration.jvm_getDefaultValue_0)

GameConfiguration.jvm_setDefault_0 <- function(this) {
        JR.send(this, "jm_setValue_1", JR.send(this, "jm_getDefaultValue_0"))
}
JR.defineMethod(GameConfiguration.jclass, "jm_setDefault_0", GameConfiguration.jvm_setDefault_0)

GameConfiguration.jvm_toString_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", "Name: ")
        JR.send(stringBuffer, "jm_append_1", this$name)
        JR.send(stringBuffer, "jm_append_1", " Min: ")
        JR.send(stringBuffer, "jm_appendint_1", JR.send(JR.send(this, "jm_getMinValue_0"), "jm_intValue_0"))
        JR.send(stringBuffer, "jm_append_1", " Max: ")
        JR.send(stringBuffer, "jm_appendint_1", JR.send(JR.send(this, "jm_getMaxValue_0"), "jm_intValue_0"))
        JR.send(stringBuffer, "jm_append_1", " Value: ")
        JR.send(stringBuffer, "jm_appendint_1", JR.send(JR.send(this, "jm_getValue_0"), "jm_intValue_0"))
        JR.send(stringBuffer, "jm_append_1", " Default: ")
        JR.send(stringBuffer, "jm_appendint_1", JR.send(JR.send(this, "jm_getDefaultValue_0"), "jm_intValue_0"))
        JR.send(stringBuffer, "jm_append_1", " Modifiable: ")
        JR.send(stringBuffer, "jm_appendboolean_1", JR.send(JR.send(this, "jm_isModifiable_0"), "jm_booleanValue_0"))
        return(JR.toString(stringBuffer))
}
JR.defineMethod(GameConfiguration.jclass, "jm_toString_0", GameConfiguration.jvm_toString_0)

GameConfiguration.jvm_setModifiable_1 <- function(this, modifiable) {
        this$modifiable <- modifiable
}
JR.defineMethod(GameConfiguration.jclass, "jm_setModifiable_1", GameConfiguration.jvm_setModifiable_1)

GameConfiguration.jvm_isModifiable_0 <- function(this) {
        return(this$modifiable)
}
JR.defineMethod(GameConfiguration.jclass, "jm_isModifiable_0", GameConfiguration.jvm_isModifiable_0)



