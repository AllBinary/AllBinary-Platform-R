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
# package org.allbinary.logic.visual.transform.info

TransformInfoObjectFactory.jclass <- JR.newClass("TransformInfoObjectFactory", function() JObject.jclass, function() list(),
    list(logUtil = NULL), FALSE)
TransformInfoObjectFactory.jcell_instance <- NULL
TransformInfoObjectFactory.jclinitDone <- FALSE
TransformInfoObjectFactory.jclinit <- function() {
    if (!TransformInfoObjectFactory.jclinitDone) {
        TransformInfoObjectFactory.jclinitDone <<- TRUE
        TransformInfoObjectFactory.jcell_instance <<- TransformInfoObjectFactory.jnew_0()
    }
    invisible(NULL)
}
TransformInfoObjectFactory.jstatic_instance <- function() { TransformInfoObjectFactory.jclinit(); TransformInfoObjectFactory.jcell_instance }
TransformInfoObjectFactory.jsetstatic_instance <- function(jvalue) { TransformInfoObjectFactory.jclinit(); TransformInfoObjectFactory.jcell_instance <<- jvalue; invisible(jvalue) }

TransformInfoObjectFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

TransformInfoObjectFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    TransformInfoObjectFactory.jfields(this)
    invisible(this)
}
TransformInfoObjectFactory.jnew_0 <- function() { this <- JR.newObject(TransformInfoObjectFactory.jclass); TransformInfoObjectFactory.jinit_0(this); this }

TransformInfoObjectFactory.jm_getInstance_0 <- function() {
        return(TransformInfoObjectFactory.jstatic_instance())
}

TransformInfoObjectFactory.jvm_getInstance_2 <- function(this, abeClientInformation, transformInfoInterface) {
        jcaught1 <- tryCatch({
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAGHELPERFACTORY"))) {
                commonStrings <- CommonStrings.jm_getInstance_0()
                JR.send(this$logUtil, "jm_putF_3", JR.concat("Creating View: ", JR.str(JR.send(transformInfoInterface, "jm_getName_0"))), this, JR.get(commonStrings, "GET_INSTANCE"))
            }
            params <- JR.newArray(NULL, 1)
            classes <- JR.newArray(NULL, 1)
            JR.aset(classes, 0, "TransformInfoInterface")
            JR.aset(params, 0, transformInfoInterface)
            anyType <- JR.send(AbeFactory.jm_getInstance_0(), "jm_getInstance_4", abeClientInformation, JR.send(transformInfoInterface, "jm_getObjectFile_0"), classes, params)
            if (is.null(anyType)) {
                if (!is.null(transformInfoInterface)) {
                    stringBuffer <- StringMaker.jnew_0()
                    JR.send(stringBuffer, "jm_append_1", "\nNo Such View Name: ")
                    JR.send(stringBuffer, "jm_append_1", JR.send(transformInfoInterface, "jm_getName_0"))
                    JR.send(stringBuffer, "jm_append_1", "\nNo Such View Object: ")
                    JR.send(stringBuffer, "jm_append_1", JR.send(transformInfoInterface, "jm_getObjectFile_0"))
                    JR.throw(Exception.jnew_1(JR.toString(stringBuffer)))
                } else {
                    JR.throw(Exception.jnew_1("No Such View Object since transformInfo is null"))
                }
            }
            return(anyType)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, LicensingException.jclass)) {
                e <- jcaught1
            error <- "Failed To Get Instance: "
            if (!is.null(transformInfoInterface)) {
                error <- JR.concat(JR.str(error), JR.str(JR.send(transformInfoInterface, "jm_getName_0")))
            }
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAGHELPERFACTORYERROR"))) {
                commonStrings <- CommonStrings.jm_getInstance_0()
                JR.send(this$logUtil, "jm_put_4", error, this, JR.get(commonStrings, "GET_INSTANCE"), e)
            }
            JR.throw(e)
            } else if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed To Get Instance: "
            if (!is.null(transformInfoInterface)) {
                error <- JR.concat(JR.str(error), JR.str(JR.send(transformInfoInterface, "jm_getName_0")))
            }
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAGHELPERFACTORYERROR"))) {
                commonStrings <- CommonStrings.jm_getInstance_0()
                JR.send(this$logUtil, "jm_put_4", error, this, JR.get(commonStrings, "GET_INSTANCE"), e)
            }
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(TransformInfoObjectFactory.jclass, "jm_getInstance_2", TransformInfoObjectFactory.jvm_getInstance_2)



