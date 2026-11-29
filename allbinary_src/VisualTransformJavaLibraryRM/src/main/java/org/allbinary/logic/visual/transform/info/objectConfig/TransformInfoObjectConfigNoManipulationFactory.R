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

TransformInfoObjectConfigNoManipulationFactory.jclass <- JR.newClass("TransformInfoObjectConfigNoManipulationFactory", function() JObject.jclass, function() list(),
    list(logUtil = NULL), FALSE)
TransformInfoObjectConfigNoManipulationFactory.jcell_instance <- NULL
TransformInfoObjectConfigNoManipulationFactory.jclinitDone <- FALSE
TransformInfoObjectConfigNoManipulationFactory.jclinit <- function() {
    if (!TransformInfoObjectConfigNoManipulationFactory.jclinitDone) {
        TransformInfoObjectConfigNoManipulationFactory.jclinitDone <<- TRUE
        TransformInfoObjectConfigNoManipulationFactory.jcell_instance <<- TransformInfoObjectConfigNoManipulationFactory.jnew_0()
    }
    invisible(NULL)
}
TransformInfoObjectConfigNoManipulationFactory.jstatic_instance <- function() { TransformInfoObjectConfigNoManipulationFactory.jclinit(); TransformInfoObjectConfigNoManipulationFactory.jcell_instance }
TransformInfoObjectConfigNoManipulationFactory.jsetstatic_instance <- function(jvalue) { TransformInfoObjectConfigNoManipulationFactory.jclinit(); TransformInfoObjectConfigNoManipulationFactory.jcell_instance <<- jvalue; invisible(jvalue) }

TransformInfoObjectConfigNoManipulationFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

TransformInfoObjectConfigNoManipulationFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    TransformInfoObjectConfigNoManipulationFactory.jfields(this)
    invisible(this)
}
TransformInfoObjectConfigNoManipulationFactory.jnew_0 <- function() { this <- JR.newObject(TransformInfoObjectConfigNoManipulationFactory.jclass); TransformInfoObjectConfigNoManipulationFactory.jinit_0(this); this }

TransformInfoObjectConfigNoManipulationFactory.jm_getInstance_0 <- function() {
        return(TransformInfoObjectConfigNoManipulationFactory.jstatic_instance())
}

TransformInfoObjectConfigNoManipulationFactory.jvm_getInstance_2 <- function(this, transformInfoInterface, objectConfigFileAbPath) {
        jcaught1 <- tryCatch({
            transformInfoObjectConfigData <- TransformInfoObjectConfigData.jm_getInstance_0()
            data <- JR.send(CryptFileReader.jnew_2(JR.get(transformInfoObjectConfigData, "UNCRYPTED_EXTENSION"), JR.get(JR.send(transformInfoObjectConfigData, "jm_getInstance_0"), "ENCRYPTED_EXTENSION")), "jm_get_1", objectConfigFileAbPath)
            return(TransformInfoObjectConfig.jnew_2(transformInfoInterface, DomDocumentHelper.jm_create_1(data)))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            commonStrings <- CommonStrings.jm_getInstance_0()
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEWERROR"))) {
                JR.send(this$logUtil, "jm_put_4", "Could Not Load Object Config", this, JR.get(commonStrings, "GET_INSTANCE"), e)
            }
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(TransformInfoObjectConfigNoManipulationFactory.jclass, "jm_getInstance_2", TransformInfoObjectConfigNoManipulationFactory.jvm_getInstance_2)



