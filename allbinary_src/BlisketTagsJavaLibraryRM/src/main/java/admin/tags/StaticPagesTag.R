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
# package admin.tags

StaticPagesTag.jclass <- JR.newClass("StaticPagesTag", function() TableTag.jclass, function() list(),
    list(logUtil = NULL, xslFile = NULL), FALSE)
StaticPagesTag.jclinitDone <- FALSE
StaticPagesTag.jclinit <- function() {
    if (!StaticPagesTag.jclinitDone) {
        StaticPagesTag.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

StaticPagesTag.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

StaticPagesTag.jinit_0 <- function(this) {
    TableTag.jinit_0(this)
    StaticPagesTag.jfields(this)
        JR.send(this, "jm_setTagHelperFactory_1", StaticPagesHelperFactory.jnew_0())
        JR.send(this, "jm_setTagRequestHelperFactory_1", StaticPagesRequestHelperFactory.jnew_0())
    invisible(this)
}
StaticPagesTag.jnew_0 <- function() { this <- JR.newObject(StaticPagesTag.jclass); StaticPagesTag.jinit_0(this); this }

StaticPagesTag.jvm_setXsl_1 <- function(this, value) {
        this$xslFile <- value
}
JR.defineMethod(StaticPagesTag.jclass, "jm_setXsl_1", StaticPagesTag.jvm_setXsl_1)

StaticPagesTag.jvm_generateStaticPages_0 <- function(this) {
        jcaught1 <- tryCatch({
            anyType <- JR.send(StaticPagesRequestHelperFactory.jnew_0(), "jm_getInstance_2", JR.send(this, "jm_getPropertiesHashMap_0"), this$pageContext)
            helperClass <- JR.className(anyType)
            method <- JR.send(helperClass, "jm_getMethod_2", "generateStaticPages", NULL)
            result <- JR.send(method, "jm_invoke_2", anyType, NULL)
            return(result)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, LicensingException.jclass)) {
                e <- jcaught1
            JR.throw(e)
            } else if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed to generate staticpages table"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "generateStaticPages()", e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(StaticPagesTag.jclass, "jm_generateStaticPages_0", StaticPagesTag.jvm_generateStaticPages_0)

StaticPagesTag.jvm_makePublic_0 <- function(this) {
        jcaught1 <- tryCatch({
            anyType <- JR.send(StaticPagesRequestHelperFactory.jnew_0(), "jm_getInstance_2", JR.send(this, "jm_getPropertiesHashMap_0"), this$pageContext)
            helperClass <- JR.className(anyType)
            method <- JR.send(helperClass, "jm_getMethod_2", "makePublic", NULL)
            result <- JR.send(method, "jm_invoke_2", anyType, NULL)
            return(result)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, LicensingException.jclass)) {
                e <- jcaught1
            JR.throw(e)
            } else if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed to makePublic"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "makePublic()", e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(StaticPagesTag.jclass, "jm_makePublic_0", StaticPagesTag.jvm_makePublic_0)

StaticPagesTag.jvm_doStartTag_0 <- function(this) {
        jcaught1 <- tryCatch({
            if (JR.send(this, "jm_isEnabled_0")) {
                if (!is.null(JR.send(this, "jm_getCommand_0"))) {
                    if (JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", SearchData.jstatic_GENERATESTATICPAGES()) == 0) {
                        JR.send(JR.send(this, "jm_getPropertiesHashMap_0"), "jm_put_2", JR.get(TransformInfoData.jm_getInstance_0(), "TEMPLATEFILENAME"), this$xslFile)
                        output <- JR.send(this, "jm_generateStaticPages_0")
                        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "JSPTAGEXTRAOUTPUT"))) {
                            JR.send(JR.send(this$pageContext, "jm_getOut_0"), "jm_print_1", output)
                        }
                    } else if (JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", SearchData.jstatic_MAKEPUBLIC()) == 0) {
                        output <- JR.send(this, "jm_makePublic_0")
                        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "JSPTAGEXTRAOUTPUT"))) {
                            JR.send(JR.send(this$pageContext, "jm_getOut_0"), "jm_print_1", output)
                        }
                    } else {
                        return(JR.sendSuper(StaticPagesTag.jclass, this, "jm_doStartTag_0"))
                    }
                }
            }
            return(TableTag.jstatic_SKIP_BODY())
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, LicensingException.jclass)) {
                e <- jcaught1
            AbResponseHandler.jm_sendJspTagLicensingRedirect_2(this$pageContext, e)
            return(TableTag.jstatic_SKIP_BODY())
            } else if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            AbResponseHandler.jm_sendJspTagRedirect_2(this$pageContext, e)
            return(TableTag.jstatic_SKIP_BODY())
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(StaticPagesTag.jclass, "jm_doStartTag_0", StaticPagesTag.jvm_doStartTag_0)



