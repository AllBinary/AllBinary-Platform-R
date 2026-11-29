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
# package taghelpers.transform.info

TransformInfoRequestHelper.jclass <- JR.newClass("TransformInfoRequestHelper", function() ModifyTable.jclass, function() list(),
    list(logUtil = NULL, transformInfoInterface = NULL), FALSE)
TransformInfoRequestHelper.jclinitDone <- FALSE
TransformInfoRequestHelper.jclinit <- function() {
    if (!TransformInfoRequestHelper.jclinitDone) {
        TransformInfoRequestHelper.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TransformInfoRequestHelper.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

TransformInfoRequestHelper.jinit_2 <- function(this, propertiesHashMap, pageContext) {
    ModifyTable.jinit_0(this)
    TransformInfoRequestHelper.jfields(this)
        this$transformInfoInterface <- TransformInfoHttpStoreNoManipulation.jnew_2(propertiesHashMap, pageContext)
    invisible(this)
}
TransformInfoRequestHelper.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(TransformInfoRequestHelper.jclass); TransformInfoRequestHelper.jinit_2(this, jp1, jp2); this }

TransformInfoRequestHelper.jvm_update_0 <- function(this) {
        jcaught1 <- tryCatch({
            success <- "Updated Successfully"
            hashMapData <- JR.send(this$transformInfoInterface, "jm_toHashMap_0")
            JR.send(TransformInfoEntityBuilder.jm_getInstance_0(), "jm_update_1", hashMapData)
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGS"))) {
                JR.send(this$logUtil, "jm_putF_3", success, this, "update()")
            }
            return(success)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed to update storefronts table"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "update()", e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(TransformInfoRequestHelper.jclass, "jm_update_0", TransformInfoRequestHelper.jvm_update_0)

TransformInfoRequestHelper.jvm_insert_0 <- function(this) {
        jcaught1 <- tryCatch({
            success <- "Added TransformInfo Successfully"
            values <- JR.send(this$transformInfoInterface, "jm_toVector_0")
            JR.send(TransformInfoEntityBuilder.jm_getInstance_0(), "jm_insert_1", values)
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGS"))) {
                JR.send(this$logUtil, "jm_putF_3", success, this, "insert()")
            }
            return(success)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed to add storefronts table"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "insert()", e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(TransformInfoRequestHelper.jclass, "jm_insert_0", TransformInfoRequestHelper.jvm_insert_0)

TransformInfoRequestHelper.jvm_delete_0 <- function(this) {
        jcaught1 <- tryCatch({
            success <- "Delete Successfully"
            JR.send(TransformInfoEntityBuilder.jm_getInstance_0(), "jm_delete_1", JR.send(this$transformInfoInterface, "jm_getKey_0"))
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGS"))) {
                JR.send(this$logUtil, "jm_putF_3", success, this, "delete()")
            }
            return(success)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed to delete storefronts table"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "delete()", e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(TransformInfoRequestHelper.jclass, "jm_delete_0", TransformInfoRequestHelper.jvm_delete_0)



