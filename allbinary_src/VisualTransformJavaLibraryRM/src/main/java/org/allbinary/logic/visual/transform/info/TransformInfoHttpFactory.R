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

TransformInfoHttpFactory.jclass <- JR.newClass("TransformInfoHttpFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
TransformInfoHttpFactory.jclinitDone <- FALSE
TransformInfoHttpFactory.jclinit <- function() {
    if (!TransformInfoHttpFactory.jclinitDone) {
        TransformInfoHttpFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TransformInfoHttpFactory.jfields <- function(this) {
    invisible(NULL)
}

TransformInfoHttpFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    TransformInfoHttpFactory.jfields(this)
    invisible(this)
}
TransformInfoHttpFactory.jnew_0 <- function() { this <- JR.newObject(TransformInfoHttpFactory.jclass); TransformInfoHttpFactory.jinit_0(this); this }

TransformInfoHttpFactory.jm_getInstance_2 <- function(propertiesHashMap, pageContext) {
        logUtil <- LogUtil.jm_getInstance_0()
        jcaught1 <- tryCatch({
            weblisketSession <- WeblisketSession.jnew_2(propertiesHashMap, pageContext)
            if (!JR.send(StringValidationUtil.jm_getInstance_0(), "jm_isEmpty_1", JR.send(weblisketSession, "jm_getStoreName_0"))) {
                storeFrontInterface <- StoreFrontFactory.jm_getInstance_1(JR.send(weblisketSession, "jm_getStoreName_0"))
                if (!is.null(storeFrontInterface)) {
                    return(TransformInfoHttpStore.jnew_3(storeFrontInterface, propertiesHashMap, pageContext))
                } else {
                    JR.throw(Exception.jnew_1(JR.concat("No StoreFront with: ", JR.str(JR.send(weblisketSession, "jm_getStoreName_0")))))
                }
            } else {
                return(TransformInfoHttpContext.jnew_2(propertiesHashMap, pageContext))
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAGHELPERFACTORYERROR"))) {
                commonStrings <- CommonStrings.jm_getInstance_0()
                JR.send(logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), "TransformInfoFactory", JR.get(commonStrings, "GET_INSTANCE"), e)
            }
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
}



