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
# package org.allbinary.logic.visual.transform

TransformFactory.jclass <- JR.newClass("TransformFactory", function() JObject.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL), FALSE)
TransformFactory.jcell_instance <- NULL
TransformFactory.jclinitDone <- FALSE
TransformFactory.jclinit <- function() {
    if (!TransformFactory.jclinitDone) {
        TransformFactory.jclinitDone <<- TRUE
        TransformFactory.jcell_instance <<- TransformFactory.jnew_0()
    }
    invisible(NULL)
}
TransformFactory.jstatic_instance <- function() { TransformFactory.jclinit(); TransformFactory.jcell_instance }
TransformFactory.jsetstatic_instance <- function(jvalue) { TransformFactory.jclinit(); TransformFactory.jcell_instance <<- jvalue; invisible(jvalue) }

TransformFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
}

TransformFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    TransformFactory.jfields(this)
    invisible(this)
}
TransformFactory.jnew_0 <- function() { this <- JR.newObject(TransformFactory.jclass); TransformFactory.jinit_0(this); this }

TransformFactory.jm_getInstance_0 <- function() {
        return(TransformFactory.jstatic_instance())
}

TransformFactory.jvm_getInstance_3 <- function(this, jp1, jp2, jp3) {
}
JR.defineMethod(TransformFactory.jclass, "jm_getInstance_3", TransformFactory.jvm_getInstance_3)

TransformFactory.jvm_getInstance_2 <- function(this, abeClientInformation, transformInfoInterface) {
        jcaught1 <- tryCatch({
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAGHELPERFACTORY"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat("Creating Transform: ", JR.str(JR.send(transformInfoInterface, "jm_getName_0"))), this, "getInstance(TransformInfoInterface)")
            }
            anyType <- JR.send(TransformInfoObjectFactory.jm_getInstance_0(), "jm_getInstance_2", abeClientInformation, transformInfoInterface)
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAGHELPERFACTORY"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat("Created Transform: ", JR.str(JR.send(transformInfoInterface, "jm_getName_0"))), this, "getInstance(TransformInfoInterface)")
            }
            return(anyType)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAGHELPERFACTORYERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "getInstance(TransformInfoInterface)", e)
            }
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(TransformFactory.jclass, "jm_getInstance_2", TransformFactory.jvm_getInstance_2)



