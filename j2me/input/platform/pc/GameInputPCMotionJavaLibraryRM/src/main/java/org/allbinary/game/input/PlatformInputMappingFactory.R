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

PlatformInputMappingFactory.jclass <- JR.newClass("PlatformInputMappingFactory", function() JObject.jclass, function() list(),
    list(logUtil = NULL, inputToGameKeyMapping = NULL), FALSE)
PlatformInputMappingFactory.jcell_instance <- NULL
PlatformInputMappingFactory.jclinitDone <- FALSE
PlatformInputMappingFactory.jclinit <- function() {
    if (!PlatformInputMappingFactory.jclinitDone) {
        PlatformInputMappingFactory.jclinitDone <<- TRUE
        PlatformInputMappingFactory.jcell_instance <<- PlatformInputMappingFactory.jnew_0()
    }
    invisible(NULL)
}
PlatformInputMappingFactory.jstatic_instance <- function() { PlatformInputMappingFactory.jclinit(); PlatformInputMappingFactory.jcell_instance }
PlatformInputMappingFactory.jsetstatic_instance <- function(jvalue) { PlatformInputMappingFactory.jclinit(); PlatformInputMappingFactory.jcell_instance <<- jvalue; invisible(jvalue) }

PlatformInputMappingFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$inputToGameKeyMapping <- PersistentInputMapping.jm_getNullInstance_0()
    invisible(NULL)
}
PlatformInputMappingFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    PlatformInputMappingFactory.jfields(this)
    invisible(this)
}
PlatformInputMappingFactory.jnew_0 <- function() { this <- JR.newObject(PlatformInputMappingFactory.jclass); PlatformInputMappingFactory.jinit_0(this); this }

PlatformInputMappingFactory.jm_getInstance_0 <- function() {
        return(PlatformInputMappingFactory.jstatic_instance())
}

PlatformInputMappingFactory.jvm_getPersistentInputMappingInstance_0 <- function(this) {
        jcaught1 <- tryCatch({
            if (JR.same(this$inputToGameKeyMapping, PersistentInputMapping.jm_getNullInstance_0())) {
                this$inputToGameKeyMapping <- MotionLaptopGameInputMapping.jnew_0()
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            commonStrings <- CommonStrings.jm_getInstance_0()
            JR.send(this$logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, JR.get(commonStrings, "GET_INSTANCE"), e)
            } else JR.throw(jcaught1)
        }
        return(this$inputToGameKeyMapping)
}
JR.defineMethod(PlatformInputMappingFactory.jclass, "jm_getPersistentInputMappingInstance_0", PlatformInputMappingFactory.jvm_getPersistentInputMappingInstance_0)



