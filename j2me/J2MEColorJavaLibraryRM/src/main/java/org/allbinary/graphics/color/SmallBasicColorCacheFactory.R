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

SmallBasicColorCacheFactory.jclass <- JR.newClass("SmallBasicColorCacheFactory", function() JObject.jclass, function() list(),
    list(SIZE = 0, INDEX_TO_COLOR = NULL, BASIC_COLOR_ARRAY = NULL, colorIndex = 0), FALSE)
SmallBasicColorCacheFactory.jcell_instance <- NULL
SmallBasicColorCacheFactory.jclinitDone <- FALSE
SmallBasicColorCacheFactory.jclinit <- function() {
    if (!SmallBasicColorCacheFactory.jclinitDone) {
        SmallBasicColorCacheFactory.jclinitDone <<- TRUE
        SmallBasicColorCacheFactory.jcell_instance <<- SmallBasicColorCacheFactory.jnew_0()
    }
    invisible(NULL)
}
SmallBasicColorCacheFactory.jstatic_instance <- function() { SmallBasicColorCacheFactory.jclinit(); SmallBasicColorCacheFactory.jcell_instance }
SmallBasicColorCacheFactory.jsetstatic_instance <- function(jvalue) { SmallBasicColorCacheFactory.jclinit(); SmallBasicColorCacheFactory.jcell_instance <<- jvalue; invisible(jvalue) }

SmallBasicColorCacheFactory.jfields <- function(this) {
    this$SIZE <- 255
    this$INDEX_TO_COLOR <- JR.newArray(0, this$SIZE)
    this$BASIC_COLOR_ARRAY <- JR.newArray(NULL, this$SIZE)
    this$colorIndex <- 0
    invisible(NULL)
}

SmallBasicColorCacheFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    SmallBasicColorCacheFactory.jfields(this)
    invisible(this)
}
SmallBasicColorCacheFactory.jnew_0 <- function() { this <- JR.newObject(SmallBasicColorCacheFactory.jclass); SmallBasicColorCacheFactory.jinit_0(this); this }

SmallBasicColorCacheFactory.jm_getInstance_0 <- function() {
        return(SmallBasicColorCacheFactory.jstatic_instance())
}

SmallBasicColorCacheFactory.jvm_add_1 <- function(this, basicDefaultColor) {
        JR.aset(this$BASIC_COLOR_ARRAY, this$colorIndex, basicDefaultColor)
        JR.aset(this$INDEX_TO_COLOR, this$colorIndex, JR.send(basicDefaultColor, "jm_intValue_0"))
        this$colorIndex <- JR.i32(this$colorIndex + 1)
}
JR.defineMethod(SmallBasicColorCacheFactory.jclass, "jm_add_1", SmallBasicColorCacheFactory.jvm_add_1)

SmallBasicColorCacheFactory.jvm_getAndOrCreate_1 <- function(this, colorAsInt) {
        basicColor <- NULL
        {
            index <- 0
            while (index < this$SIZE) {
            if (JR.aget(this$INDEX_TO_COLOR, index) == colorAsInt) {
                return(JR.aget(this$BASIC_COLOR_ARRAY, index))
            }
                index <- JR.i32(index + 1)
            }
        }
        ALPHA_MASK <- JR.i32(0xFF000000)
        basicColor <- JR.send(BasicColorFactory.jm_getInstance_0(), "jm_createInstanceAN_3", JR.band(colorAsInt, ALPHA_MASK), JR.band(colorAsInt, 0x00FFFFFF), JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
        JR.send(this, "jm_add_1", basicColor)
        return(basicColor)
}
JR.defineMethod(SmallBasicColorCacheFactory.jclass, "jm_getAndOrCreate_1", SmallBasicColorCacheFactory.jvm_getAndOrCreate_1)



