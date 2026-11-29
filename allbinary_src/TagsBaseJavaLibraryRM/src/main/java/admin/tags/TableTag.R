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

TableTag.jclass <- JR.newClass("TableTag", function() PropertiesTag.jclass, function() list(),
    list(logUtil = NULL, enabled = NULL, tagHelperFactoryInterface = NULL, tagRequestHelperFactoryInterface = NULL, requestObject = NULL, current = NULL, total = NULL), FALSE)
TableTag.jclinitDone <- FALSE
TableTag.jclinit <- function() {
    if (!TableTag.jclinitDone) {
        TableTag.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TableTag.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

TableTag.jinit_0 <- function(this) {
    PropertiesTag.jinit_0(this)
    TableTag.jfields(this)
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "JSPTAG"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
        }
    invisible(this)
}
TableTag.jnew_0 <- function() { this <- JR.newObject(TableTag.jclass); TableTag.jinit_0(this); this }

TableTag.jvm_setIsSelected_1 <- function(this, enabled) {
        this$enabled <- enabled
}
JR.defineMethod(TableTag.jclass, "jm_setIsSelected_1", TableTag.jvm_setIsSelected_1)

TableTag.jvm_isEnabled_0 <- function(this) {
        if (!JR.send(StringValidationUtil.jm_getInstance_0(), "jm_isEmpty_1", this$enabled)) {
            if (JR.send(BooleanUtil.jm_getInstance_0(), "jm_getFromString_1", this$enabled) || JR.compareTo(this$enabled, "on") == 0) {
                return(TRUE)
            }
        }
        return(FALSE)
}
JR.defineMethod(TableTag.jclass, "jm_isEnabled_0", TableTag.jvm_isEnabled_0)

TableTag.jvm_setTagHelperFactory_1 <- function(this, tagHelperFactoryInterface) {
        this$tagHelperFactoryInterface <- tagHelperFactoryInterface
}
JR.defineMethod(TableTag.jclass, "jm_setTagHelperFactory_1", TableTag.jvm_setTagHelperFactory_1)

TableTag.jvm_getTagHelperFactoryInterface_0 <- function(this) {
        return(this$tagHelperFactoryInterface)
}
JR.defineMethod(TableTag.jclass, "jm_getTagHelperFactoryInterface_0", TableTag.jvm_getTagHelperFactoryInterface_0)

TableTag.jvm_setTagRequestHelperFactory_1 <- function(this, tagHelperFactoryInterface) {
        this$tagRequestHelperFactoryInterface <- tagHelperFactoryInterface
}
JR.defineMethod(TableTag.jclass, "jm_setTagRequestHelperFactory_1", TableTag.jvm_setTagRequestHelperFactory_1)

TableTag.jvm_getTagRequestHelperFactoryInterface_0 <- function(this) {
        return(this$tagRequestHelperFactoryInterface)
}
JR.defineMethod(TableTag.jclass, "jm_getTagRequestHelperFactoryInterface_0", TableTag.jvm_getTagRequestHelperFactoryInterface_0)

TableTag.jvm_setCurrent_1 <- function(this, current) {
        this$current <- current
}
JR.defineMethod(TableTag.jclass, "jm_setCurrent_1", TableTag.jvm_setCurrent_1)

TableTag.jvm_getCurrent_0 <- function(this) {
        return(this$current)
}
JR.defineMethod(TableTag.jclass, "jm_getCurrent_0", TableTag.jvm_getCurrent_0)

TableTag.jvm_setTotal_1 <- function(this, total) {
        this$total <- total
}
JR.defineMethod(TableTag.jclass, "jm_setTotal_1", TableTag.jvm_setTotal_1)

TableTag.jvm_getTotal_0 <- function(this) {
        return(this$total)
}
JR.defineMethod(TableTag.jclass, "jm_getTotal_0", TableTag.jvm_getTotal_0)

TableTag.jvm_drop_0 <- function(this) {
        jcaught1 <- tryCatch({
            anyType <- JR.send(JR.send(this, "jm_getTagHelperFactoryInterface_0"), "jm_getInstance_2", JR.send(this, "jm_getPropertiesHashMap_0"), this$pageContext)
            addressHelperClass <- JR.className(anyType)
            method <- JR.send(addressHelperClass, "jm_getMethod_2", "drop", NULL)
            result <- JR.send(method, "jm_invoke_2", anyType, NULL)
            return(result)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed to drop table"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "DROP"), e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(TableTag.jclass, "jm_drop_0", TableTag.jvm_drop_0)

TableTag.jvm_create_0 <- function(this) {
        jcaught1 <- tryCatch({
            anyType <- JR.send(JR.send(this, "jm_getTagHelperFactoryInterface_0"), "jm_getInstance_2", JR.send(this, "jm_getPropertiesHashMap_0"), this$pageContext)
            addressHelperClass <- JR.className(anyType)
            method <- JR.send(addressHelperClass, "jm_getMethod_2", "create", NULL)
            result <- JR.send(method, "jm_invoke_2", anyType, NULL)
            return(result)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed to create table"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "create()", e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(TableTag.jclass, "jm_create_0", TableTag.jvm_create_0)

TableTag.jvm_restore_0 <- function(this) {
        jcaught1 <- tryCatch({
            anyType <- JR.send(JR.send(this, "jm_getTagHelperFactoryInterface_0"), "jm_getInstance_2", JR.send(this, "jm_getPropertiesHashMap_0"), this$pageContext)
            addressHelperClass <- JR.className(anyType)
            method <- JR.send(addressHelperClass, "jm_getMethod_2", "restore", NULL)
            result <- JR.send(method, "jm_invoke_2", anyType, NULL)
            return(result)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed to restore backup"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "restore()", e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(TableTag.jclass, "jm_restore_0", TableTag.jvm_restore_0)

TableTag.jvm_backup_0 <- function(this) {
        jcaught1 <- tryCatch({
            anyType <- JR.send(JR.send(this, "jm_getTagHelperFactoryInterface_0"), "jm_getInstance_2", JR.send(this, "jm_getPropertiesHashMap_0"), this$pageContext)
            addressHelperClass <- JR.className(anyType)
            method <- JR.send(addressHelperClass, "jm_getMethod_2", "backup", NULL)
            result <- JR.send(method, "jm_invoke_2", anyType, NULL)
            return(result)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed to make backup"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "backup()", e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(TableTag.jclass, "jm_backup_0", TableTag.jvm_backup_0)

TableTag.jvm_insert_0 <- function(this) {
        jcaught1 <- tryCatch({
            helperClass <- JR.className(this$requestObject)
            method <- JR.send(helperClass, "jm_getMethod_2", "insert", NULL)
            result <- JR.send(method, "jm_invoke_2", this$requestObject, NULL)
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
JR.defineMethod(TableTag.jclass, "jm_insert_0", TableTag.jvm_insert_0)

TableTag.jvm_delete_0 <- function(this) {
        jcaught1 <- tryCatch({
            helperClass <- JR.className(this$requestObject)
            method <- JR.send(helperClass, "jm_getMethod_2", JR.get(this$commonStrings, "delete"), NULL)
            result <- JR.send(method, "jm_invoke_2", this$requestObject, NULL)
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
JR.defineMethod(TableTag.jclass, "jm_delete_0", TableTag.jvm_delete_0)

TableTag.jvm_update_0 <- function(this) {
        jcaught1 <- tryCatch({
            helperClass <- JR.className(this$requestObject)
            method <- JR.send(helperClass, "jm_getMethod_2", "update", NULL)
            result <- JR.send(method, "jm_invoke_2", this$requestObject, NULL)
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
JR.defineMethod(TableTag.jclass, "jm_update_0", TableTag.jvm_update_0)

TableTag.jvm_doStartTag_0 <- function(this) {
        jcaught1 <- tryCatch({
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "JSPTAG"))) {
                request <- JR.send(this$pageContext, "jm_getRequest_0")
                stringBuffer <- StringMaker.jnew_0()
                JR.send(stringBuffer, "jm_append_1", "TableTag Helper: ")
                JR.send(stringBuffer, "jm_append_1", JR.className(JR.send(this, "jm_getTagHelperFactoryInterface_0")))
                JR.send(stringBuffer, "jm_append_1", " Request URI: ")
                JR.send(stringBuffer, "jm_append_1", JR.send(request, "jm_getRequestURI_0"))
                JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, JR.get(this$tagStrings, "DO_START_TAG"))
            }
            if (!is.null(JR.send(this, "jm_getTagRequestHelperFactoryInterface_0"))) {
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "JSPTAG"))) {
                    JR.send(this$logUtil, "jm_putF_3", JR.concat("TableTag RequestHelper: ", JR.str(JR.className(JR.send(this, "jm_getTagRequestHelperFactoryInterface_0")))), this, JR.get(this$tagStrings, "DO_START_TAG"))
                }
            } else {
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "JSPTAG"))) {
                    JR.send(this$logUtil, "jm_putF_3", "TableTag RequestHelper: null", this, JR.get(this$tagStrings, "DO_START_TAG"))
                }
            }
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "JSPTAG"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat("TableTag this.getCommand(): ", JR.str(JR.send(this, "jm_getCommand_0"))), this, JR.get(this$tagStrings, "DO_START_TAG"))
            }
            if (JR.send(this, "jm_isEnabled_0")) {
                if (!is.null(JR.send(this, "jm_getCommand_0"))) {
                    if (JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", JR.get(this$commonStrings, "INSERT")) == 0 || JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", JR.get(SqlStrings.jm_getInstance_0(), "INSERT_INTO")) == 0 || JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", JR.get(this$commonStrings, "DELETE")) == 0 || JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", JR.get(this$commonStrings, "UPDATE")) == 0 || JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", JR.get(SqlStrings.jm_getInstance_0(), "UPDATE")) == 0) {
                        this$requestObject <- JR.send(JR.send(this, "jm_getTagRequestHelperFactoryInterface_0"), "jm_getInstance_2", JR.send(this, "jm_getPropertiesHashMap_0"), this$pageContext)
                    }
                    if (JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", JR.get(this$commonStrings, "INSERT")) == 0 || JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", JR.get(SqlStrings.jm_getInstance_0(), "INSERT_INTO")) == 0) {
                        JR.send(this, "jm_insert_0")
                    } else if (JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", JR.get(this$commonStrings, "DELETE")) == 0) {
                        JR.send(this, "jm_delete_0")
                    } else if (JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", JR.get(this$commonStrings, "UPDATE")) == 0 || JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", JR.get(SqlStrings.jm_getInstance_0(), "UPDATE")) == 0) {
                        JR.send(this, "jm_update_0")
                    }
                    if (JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", GLOBALS2.jstatic_BACKUP()) == 0) {
                        output <- JR.send(this, "jm_backup_0")
                        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "JSPTAGEXTRAOUTPUT"))) {
                            JR.send(JR.send(this$pageContext, "jm_getOut_0"), "jm_print_1", JR.concat(JR.str(output), "<br />"))
                        }
                        return(PropertiesTag.jstatic_SKIP_BODY())
                    } else if (JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", GLOBALS2.jstatic_RESTORE()) == 0) {
                        JR.send(JR.send(this, "jm_getPropertiesHashMap_0"), "jm_put_2", "current", JR.send(this, "jm_getCurrent_0"))
                        JR.send(JR.send(this, "jm_getPropertiesHashMap_0"), "jm_put_2", "total", JR.send(this, "jm_getTotal_0"))
                        output <- JR.send(this, "jm_restore_0")
                        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "JSPTAGEXTRAOUTPUT"))) {
                            JR.send(JR.send(this$pageContext, "jm_getOut_0"), "jm_print_1", JR.concat(JR.str(output), "<br />"))
                        }
                        return(PropertiesTag.jstatic_SKIP_BODY())
                    } else if (JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", JR.get(this$commonStrings, "DROP")) == 0) {
                        output <- JR.send(this, "jm_drop_0")
                        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "JSPTAGEXTRAOUTPUT"))) {
                            JR.send(JR.send(this$pageContext, "jm_getOut_0"), "jm_print_1", JR.concat(JR.str(output), "<br />"))
                        }
                        return(PropertiesTag.jstatic_SKIP_BODY())
                    } else if (JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", JR.get(this$commonStrings, "CREATE")) == 0) {
                        output <- JR.send(this, "jm_create_0")
                        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "JSPTAGEXTRAOUTPUT"))) {
                            JR.send(JR.send(this$pageContext, "jm_getOut_0"), "jm_print_1", JR.concat(JR.str(output), "<br />"))
                        }
                        return(PropertiesTag.jstatic_SKIP_BODY())
                    } else if (JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", JR.get(this$commonStrings, "INSERT")) == 0) {
                        output <- JR.send(this, "jm_insert_0")
                        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "JSPTAGEXTRAOUTPUT"))) {
                            JR.send(JR.send(this$pageContext, "jm_getOut_0"), "jm_print_1", JR.concat(JR.str(output), "<br />"))
                        }
                    } else if (JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", JR.get(this$commonStrings, "DELETE")) == 0) {
                        output <- JR.send(this, "jm_delete_0")
                        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "JSPTAGEXTRAOUTPUT"))) {
                            JR.send(JR.send(this$pageContext, "jm_getOut_0"), "jm_print_1", JR.concat(JR.str(output), "<br />"))
                        }
                    } else if (JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", JR.get(this$commonStrings, "UPDATE")) == 0) {
                        output <- JR.send(this, "jm_update_0")
                        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "JSPTAGEXTRAOUTPUT"))) {
                            JR.send(JR.send(this$pageContext, "jm_getOut_0"), "jm_print_1", JR.concat(JR.str(output), "<br />"))
                        }
                    }
                }
            }
            return(PropertiesTag.jstatic_EVAL_BODY_INCLUDE())
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, LicensingException.jclass)) {
                e <- jcaught1
            AbResponseHandler.jm_sendJspTagLicensingRedirect_2(this$pageContext, e)
            return(PropertiesTag.jstatic_SKIP_BODY())
            } else if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            AbResponseHandler.jm_sendJspTagRedirect_2(this$pageContext, e)
            return(PropertiesTag.jstatic_SKIP_BODY())
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(TableTag.jclass, "jm_doStartTag_0", TableTag.jvm_doStartTag_0)



