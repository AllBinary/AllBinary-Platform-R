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
# package org.allbinary.logic.visual.transform.template

TransformTemplateFactory.jclass <- JR.newClass("TransformTemplateFactory", function() JObject.jclass, function() list(),
    list(logUtil = NULL), FALSE)
TransformTemplateFactory.jcell_instance <- NULL
TransformTemplateFactory.jclinitDone <- FALSE
TransformTemplateFactory.jclinit <- function() {
    if (!TransformTemplateFactory.jclinitDone) {
        TransformTemplateFactory.jclinitDone <<- TRUE
        TransformTemplateFactory.jcell_instance <<- TransformTemplateFactory.jnew_0()
    }
    invisible(NULL)
}
TransformTemplateFactory.jstatic_instance <- function() { TransformTemplateFactory.jclinit(); TransformTemplateFactory.jcell_instance }
TransformTemplateFactory.jsetstatic_instance <- function(jvalue) { TransformTemplateFactory.jclinit(); TransformTemplateFactory.jcell_instance <<- jvalue; invisible(jvalue) }

TransformTemplateFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

TransformTemplateFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    TransformTemplateFactory.jfields(this)
    invisible(this)
}
TransformTemplateFactory.jnew_0 <- function() { this <- JR.newObject(TransformTemplateFactory.jclass); TransformTemplateFactory.jinit_0(this); this }

TransformTemplateFactory.jm_getInstance_0 <- function() {
        return(TransformTemplateFactory.jstatic_instance())
}

TransformTemplateFactory.jvm_getInstance_4 <- function(this, abeClientInformation, templateName, propertiesHashMap, pageContext) {
        jcaught1 <- tryCatch({
            transformInfoEntity <- TransformInfoEntityBuilder.jm_getInstance_0()
            transformInfoInterface <- JR.send(transformInfoEntity, "jm_get_3", templateName, propertiesHashMap, pageContext)
            return(JR.send(TransformInfoObjectFactory.jm_getInstance_0(), "jm_getInstance_2", abeClientInformation, transformInfoInterface))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed To Get Instance"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAGHELPERFACTORYERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.concat(JR.str(JR.concat(JR.str(error), JR.str(templateName))), "->TemplateFactory"), this, "getInstance(viewName, HashMap, PageContext)", e)
            }
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(TransformTemplateFactory.jclass, "jm_getInstance_4", TransformTemplateFactory.jvm_getInstance_4)



