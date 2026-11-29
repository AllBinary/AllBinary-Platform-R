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
# package tags

ModifyTag.jclass <- JR.newClass("ModifyTag", function() HelperTag.jclass, function() list(),
    list(logUtil = NULL), FALSE)
ModifyTag.jclinitDone <- FALSE
ModifyTag.jclinit <- function() {
    if (!ModifyTag.jclinitDone) {
        ModifyTag.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ModifyTag.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

ModifyTag.jinit_1 <- function(this, tagHelperFactoryInterface) {
        HelperTag.jinit_1(this, tagHelperFactoryInterface)
        ModifyTag.jfields(this)
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "JSPTAG"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
        }
    invisible(this)
}
ModifyTag.jnew_1 <- function(jp1) { this <- JR.newObject(ModifyTag.jclass); ModifyTag.jinit_1(this, jp1); this }

ModifyTag.jvm_insert_0 <- function(this) {
        jcaught1 <- tryCatch({
            helperClass <- JR.className(JR.send(this, "jm_getHelper_0"))
            method <- JR.send(helperClass, "jm_getMethod_2", "insert", NULL)
            result <- JR.send(method, "jm_invoke_2", JR.send(this, "jm_getHelper_0"), NULL)
            return(result)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed to insert"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "insert()", e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(ModifyTag.jclass, "jm_insert_0", ModifyTag.jvm_insert_0)

ModifyTag.jvm_delete_0 <- function(this) {
        jcaught1 <- tryCatch({
            helperClass <- JR.className(JR.send(this, "jm_getHelper_0"))
            method <- JR.send(helperClass, "jm_getMethod_2", JR.get(this$commonStrings, "delete"), NULL)
            result <- JR.send(method, "jm_invoke_2", JR.send(this, "jm_getHelper_0"), NULL)
            return(result)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed to delete"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "delete()", e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(ModifyTag.jclass, "jm_delete_0", ModifyTag.jvm_delete_0)

ModifyTag.jvm_update_0 <- function(this) {
        jcaught1 <- tryCatch({
            helperClass <- JR.className(JR.send(this, "jm_getHelper_0"))
            method <- JR.send(helperClass, "jm_getMethod_2", "update", NULL)
            result <- JR.send(method, "jm_invoke_2", JR.send(this, "jm_getHelper_0"), NULL)
            return(result)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed to update"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "update()", e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(ModifyTag.jclass, "jm_update_0", ModifyTag.jvm_update_0)

ModifyTag.jvm_doStartTag_0 <- function(this) {
        jcaught1 <- tryCatch({
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "JSPTAG"))) {
                request <- JR.send(this$pageContext, "jm_getRequest_0")
                stringBuffer <- StringMaker.jnew_0()
                JR.send(stringBuffer, "jm_append_1", "Command: ")
                JR.send(stringBuffer, "jm_append_1", JR.send(this, "jm_getCommand_0"))
                JR.send(stringBuffer, "jm_append_1", " Request URI: ")
                JR.send(stringBuffer, "jm_append_1", JR.send(request, "jm_getRequestURI_0"))
                JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, JR.get(this$tagStrings, "DO_START_TAG"))
            }
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "JSPTAG"))) {
                invisible(NULL)
            }
            if (!is.null(JR.send(this, "jm_getCommand_0"))) {
                JR.send(this, "jm_setHelper_0")
                commonStrings <- CommonStrings.jm_getInstance_0()
                if (JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", JR.get(commonStrings, "INSERT")) == 0) {
                    output <- JR.send(this, "jm_insert_0")
                    if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "JSPTAGEXTRAOUTPUT"))) {
                        JR.send(JR.send(this$pageContext, "jm_getOut_0"), "jm_print_1", JR.concat(JR.str(output), "<br />"))
                    }
                } else if (JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", JR.get(commonStrings, "DELETE")) == 0) {
                    output <- JR.send(this, "jm_delete_0")
                    if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "JSPTAGEXTRAOUTPUT"))) {
                        JR.send(JR.send(this$pageContext, "jm_getOut_0"), "jm_print_1", JR.concat(JR.str(output), "<br />"))
                    }
                } else if (JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", JR.get(commonStrings, "UPDATE")) == 0) {
                    output <- JR.send(this, "jm_update_0")
                    if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "JSPTAGEXTRAOUTPUT"))) {
                        JR.send(JR.send(this$pageContext, "jm_getOut_0"), "jm_print_1", JR.concat(JR.str(output), "<br />"))
                    }
                }
            }
            return(this$EVAL_BODY_INCLUDE)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, LicensingException.jclass)) {
                e <- jcaught1
            AbResponseHandler.jm_sendJspTagLicensingRedirect_2(this$pageContext, e)
            return(HelperTag.jstatic_SKIP_BODY())
            } else if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            AbResponseHandler.jm_sendJspTagRedirect_2(this$pageContext, e)
            return(HelperTag.jstatic_SKIP_BODY())
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(ModifyTag.jclass, "jm_doStartTag_0", ModifyTag.jvm_doStartTag_0)



