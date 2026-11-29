# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.game.ag.layer.hud.basic

NumberStringHudFactory.jclass <- JR.newClass("NumberStringHudFactory", function() JObject.jclass, function() list(),
    list(NULL_NUMBER_STRING_HUD = NULL), FALSE)
NumberStringHudFactory.jcell_instance <- NULL
NumberStringHudFactory.jclinitDone <- FALSE
NumberStringHudFactory.jclinit <- function() {
    if (!NumberStringHudFactory.jclinitDone) {
        NumberStringHudFactory.jclinitDone <<- TRUE
        NumberStringHudFactory.jcell_instance <<- NullUtil.jm_getInstance_0()
    }
    invisible(NULL)
}
NumberStringHudFactory.jstatic_instance <- function() { NumberStringHudFactory.jclinit(); NumberStringHudFactory.jcell_instance }
NumberStringHudFactory.jsetstatic_instance <- function(jvalue) { NumberStringHudFactory.jclinit(); NumberStringHudFactory.jcell_instance <<- jvalue; invisible(jvalue) }

NumberStringHudFactory.jfields <- function(this) {
    this$NULL_NUMBER_STRING_HUD <- JR.send(this, "jm_createHud_0")
    invisible(NULL)
}
NumberStringHudFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    NumberStringHudFactory.jfields(this)
    invisible(this)
}
NumberStringHudFactory.jnew_0 <- function() { this <- JR.newObject(NumberStringHudFactory.jclass); NumberStringHudFactory.jinit_0(this); this }

NumberStringHudFactory.jm_getInstance_0 <- function() {
        if (JR.same(NumberStringHudFactory.jstatic_instance(), NullUtil.jm_getInstance_0())) {
            NumberStringHudFactory.jsetstatic_instance(NumberStringHudFactory.jnew_0())
        }
        return(NumberStringHudFactory.jstatic_instance())
}

NumberStringHudFactory.jvm_createHud_0 <- function(this) {
        jcaught1 <- tryCatch({
            return(NumberStringHud.jnew_6(JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), 9, JR.get(BasicHudFactory.jm_getInstance_0(), "ABSOLUTE"), 1, 0, JR.get(BasicColorFactory.jm_getInstance_0(), "NULL_COLOR")))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            logUtil <- LogUtil.jm_getInstance_0()
            commonStrings <- CommonStrings.jm_getInstance_0()
            JR.send(logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, JR.get(commonStrings, "CONSTRUCTOR"), e)
            JR.throw(RuntimeException.jnew_0())
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(NumberStringHudFactory.jclass, "jm_createHud_0", NumberStringHudFactory.jvm_createHud_0)



