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

CategoryTag.jclass <- JR.newClass("CategoryTag", function() TableTag.jclass, function() list(),
    list(logUtil = NULL, xsl = NULL), FALSE)
CategoryTag.jclinitDone <- FALSE
CategoryTag.jclinit <- function() {
    if (!CategoryTag.jclinitDone) {
        CategoryTag.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CategoryTag.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

CategoryTag.jinit_0 <- function(this) {
    TableTag.jinit_0(this)
    CategoryTag.jfields(this)
        JR.send(this, "jm_setTagHelperFactory_1", CategoryHelperFactory.jnew_0())
        JR.send(this, "jm_setTagRequestHelperFactory_1", CategoryRequestHelperFactory.jnew_0())
    invisible(this)
}
CategoryTag.jnew_0 <- function() { this <- JR.newObject(CategoryTag.jclass); CategoryTag.jinit_0(this); this }

CategoryTag.jvm_setXsl_1 <- function(this, value) {
        this$xsl <- value
}
JR.defineMethod(CategoryTag.jclass, "jm_setXsl_1", CategoryTag.jvm_setXsl_1)

CategoryTag.jvm_viewCategory_0 <- function(this) {
        jcaught1 <- tryCatch({
            anyType <- JR.send(CategoryRequestHelperFactory.jnew_0(), "jm_getInstance_2", JR.send(this, "jm_getPropertiesHashMap_0"), this$pageContext)
            helperClass <- JR.className(anyType)
            method <- JR.send(helperClass, "jm_getMethod_2", "viewCategory", NULL)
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
            error <- "Failed to view a Category"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "viewCategory()", e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(CategoryTag.jclass, "jm_viewCategory_0", CategoryTag.jvm_viewCategory_0)

CategoryTag.jvm_viewCategories_0 <- function(this) {
        jcaught1 <- tryCatch({
            anyType <- JR.send(CategoryRequestHelperFactory.jnew_0(), "jm_getInstance_2", JR.send(this, "jm_getPropertiesHashMap_0"), this$pageContext)
            helperClass <- JR.className(anyType)
            method <- JR.send(helperClass, "jm_getMethod_2", "viewCategories", NULL)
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
            error <- "Failed to view a Categories"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "viewCategories()", e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(CategoryTag.jclass, "jm_viewCategories_0", CategoryTag.jvm_viewCategories_0)

CategoryTag.jvm_doStartTag_0 <- function(this) {
        jcaught1 <- tryCatch({
            if (JR.send(this, "jm_isEnabled_0")) {
                if (!is.null(JR.send(this, "jm_getCommand_0"))) {
                    JR.send(JR.send(this, "jm_getPropertiesHashMap_0"), "jm_put_2", JR.get(TransformInfoData.jm_getInstance_0(), "TEMPLATEFILENAME"), this$xsl)
                    if (JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", JR.get(CategoryData.jm_getInstance_0(), "VIEW")) == 0) {
                        output <- JR.send(this, "jm_viewCategory_0")
                        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "JSPTAGEXTRAOUTPUT"))) {
                            JR.send(JR.send(this$pageContext, "jm_getOut_0"), "jm_print_1", output)
                        }
                    } else if (JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", JR.get(CategoryData.jm_getInstance_0(), "VIEW")) == 0) {
                        output <- JR.send(this, "jm_viewCategories_0")
                        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "JSPTAGEXTRAOUTPUT"))) {
                            JR.send(JR.send(this$pageContext, "jm_getOut_0"), "jm_print_1", output)
                        }
                    } else {
                        return(JR.sendSuper(CategoryTag.jclass, this, "jm_doStartTag_0"))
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
JR.defineMethod(CategoryTag.jclass, "jm_doStartTag_0", CategoryTag.jvm_doStartTag_0)



