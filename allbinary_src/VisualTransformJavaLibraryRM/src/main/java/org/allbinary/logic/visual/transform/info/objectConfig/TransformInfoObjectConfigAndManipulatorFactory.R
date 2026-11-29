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
# package org.allbinary.logic.visual.transform.info.objectConfig

TransformInfoObjectConfigAndManipulatorFactory.jclass <- JR.newClass("TransformInfoObjectConfigAndManipulatorFactory", function() TransformInfoObjectConfigAndManipulatorFactoryBase.jclass, function() list(),
    list(logUtil = NULL), FALSE)
TransformInfoObjectConfigAndManipulatorFactory.jcell_instance <- NULL
TransformInfoObjectConfigAndManipulatorFactory.jclinitDone <- FALSE
TransformInfoObjectConfigAndManipulatorFactory.jclinit <- function() {
    if (!TransformInfoObjectConfigAndManipulatorFactory.jclinitDone) {
        TransformInfoObjectConfigAndManipulatorFactory.jclinitDone <<- TRUE
        TransformInfoObjectConfigAndManipulatorFactory.jcell_instance <<- TransformInfoObjectConfigAndManipulatorFactory.jnew_0()
    }
    invisible(NULL)
}
TransformInfoObjectConfigAndManipulatorFactory.jstatic_instance <- function() { TransformInfoObjectConfigAndManipulatorFactory.jclinit(); TransformInfoObjectConfigAndManipulatorFactory.jcell_instance }
TransformInfoObjectConfigAndManipulatorFactory.jsetstatic_instance <- function(jvalue) { TransformInfoObjectConfigAndManipulatorFactory.jclinit(); TransformInfoObjectConfigAndManipulatorFactory.jcell_instance <<- jvalue; invisible(jvalue) }

TransformInfoObjectConfigAndManipulatorFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

TransformInfoObjectConfigAndManipulatorFactory.jinit_0 <- function(this) {
    TransformInfoObjectConfigAndManipulatorFactoryBase.jinit_0(this)
    TransformInfoObjectConfigAndManipulatorFactory.jfields(this)
    invisible(this)
}
TransformInfoObjectConfigAndManipulatorFactory.jnew_0 <- function() { this <- JR.newObject(TransformInfoObjectConfigAndManipulatorFactory.jclass); TransformInfoObjectConfigAndManipulatorFactory.jinit_0(this); this }

TransformInfoObjectConfigAndManipulatorFactory.jm_getInstance_0 <- function() {
        return(TransformInfoObjectConfigAndManipulatorFactory.jstatic_instance())
}

TransformInfoObjectConfigAndManipulatorFactory.jvm_getInstance_3 <- function(this, jp1, jp2, jp3) {
}
JR.defineMethod(TransformInfoObjectConfigAndManipulatorFactory.jclass, "jm_getInstance_3", TransformInfoObjectConfigAndManipulatorFactory.jvm_getInstance_3)

TransformInfoObjectConfigAndManipulatorFactory.jvm_getInstance_2 <- function(this, abeClientInformation, transformInfoInterface) {
        jcaught1 <- tryCatch({
            stringValidationUtil <- StringValidationUtil.jm_getInstance_0()
            if (!is.null(transformInfoInterface) && !JR.send(stringValidationUtil, "jm_isEmpty_1", JR.send(transformInfoInterface, "jm_getStoreName_0"))) {
                return(GenericStoreTransformInfoObjectConfig.jnew_2(abeClientInformation, transformInfoInterface))
            } else {
                return(TransformInfoObjectConfig.jnew_1(transformInfoInterface))
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed To Get Instance: "
            if (!is.null(transformInfoInterface)) {
                error <- JR.concat(JR.str(error), JR.str(JR.send(transformInfoInterface, "jm_getName_0")))
            }
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAGHELPERFACTORYERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), TransformInfoObjectConfigAndManipulatorFactory.jm_getInstance_0(), JR.get(this$commonStrings, "GET_INSTANCE"), e)
            }
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(TransformInfoObjectConfigAndManipulatorFactory.jclass, "jm_getInstance_2", TransformInfoObjectConfigAndManipulatorFactory.jvm_getInstance_2)



