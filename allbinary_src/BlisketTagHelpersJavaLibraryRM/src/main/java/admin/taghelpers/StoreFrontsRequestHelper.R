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
# package admin.taghelpers

StoreFrontsRequestHelper.jclass <- JR.newClass("StoreFrontsRequestHelper", function() ModifyTable.jclass, function() list(),
    list(logUtil = NULL, abeClientInformation = NULL, pageContext = NULL, request = NULL, weblisketSession = NULL, storeName = NULL, modifyingStoreFrontInterface = NULL, portion = NULL), FALSE)
StoreFrontsRequestHelper.jclinitDone <- FALSE
StoreFrontsRequestHelper.jclinit <- function() {
    if (!StoreFrontsRequestHelper.jclinitDone) {
        StoreFrontsRequestHelper.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

StoreFrontsRequestHelper.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$abeClientInformation <- ServiceClientInformationInterfaceFactory.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

StoreFrontsRequestHelper.jinit_2 <- function(this, hashMap, pageContext) {
    ModifyTable.jinit_0(this)
    StoreFrontsRequestHelper.jfields(this)
        this$pageContext <- pageContext
        this$request <- JR.send(pageContext, "jm_getRequest_0")
        this$weblisketSession <- WeblisketSession.jnew_2(hashMap, pageContext)
        this$portion <- Portion.jnew_1(hashMap)
        JR.send(this, "jm_getFormData_0")
    invisible(this)
}
StoreFrontsRequestHelper.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(StoreFrontsRequestHelper.jclass); StoreFrontsRequestHelper.jinit_2(this, jp1, jp2); this }

StoreFrontsRequestHelper.jvm_getFormData_0 <- function(this) {
        this$storeName <- JR.send(this$weblisketSession, "jm_getStoreName_0")
        this$modifyingStoreFrontInterface <- StoreFront.jnew_1(this$request)
}
JR.defineMethod(StoreFrontsRequestHelper.jclass, "jm_getFormData_0", StoreFrontsRequestHelper.jvm_getFormData_0)

StoreFrontsRequestHelper.jvm_update_0 <- function(this) {
        jcaught1 <- tryCatch({
            success <- "Updated Successfully"
            hashMapData <- JR.send(this$modifyingStoreFrontInterface, "jm_toHashMap_0")
            JR.send(JR.send(StoreFrontsEntityFactory.jm_getInstance_0(), "jm_getStoreFrontsEntityInstance_0"), "jm_update_1", hashMapData)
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
JR.defineMethod(StoreFrontsRequestHelper.jclass, "jm_update_0", StoreFrontsRequestHelper.jvm_update_0)

StoreFrontsRequestHelper.jvm_sendStoreCreatedEmails_0 <- function(this) {
        storeManagerEmailSubject <- JR.concat("Store Manager Nofification For Store: ", JR.str(JR.send(this$modifyingStoreFrontInterface, "jm_getName_0")))
        adminEmailSubject <- JR.concat("Admin Notification For Store: ", JR.str(JR.send(this$modifyingStoreFrontInterface, "jm_getName_0")))
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", "Store Created: ")
        JR.send(stringBuffer, "jm_append_1", JR.send(this$modifyingStoreFrontInterface, "jm_getName_0"))
        JR.send(stringBuffer, "jm_append_1", "\n\n")
        JR.send(stringBuffer, "jm_append_1", "Click here for the Admin Interface:\n")
        JR.send(stringBuffer, "jm_append_1", JR.send(this$modifyingStoreFrontInterface, "jm_getCurrentHomeHostName_0"))
        JR.send(stringBuffer, "jm_append_1", "/admin/login.jsp\n\n")
        JR.send(stringBuffer, "jm_append_1", "Goto Your Store:\n")
        JR.send(stringBuffer, "jm_append_1", JR.send(this$modifyingStoreFrontInterface, "jm_getCurrentHomeHostName_0"))
        JR.send(stringBuffer, "jm_append_1", JR.send(this$modifyingStoreFrontInterface, "jm_getName_0"))
        JR.send(stringBuffer, "jm_append_1", "/index.jsp")
        JR.send(stringBuffer, "jm_append_1", "\n\n")
        JR.send(stringBuffer, "jm_append_1", "UserName: ")
        JR.send(stringBuffer, "jm_append_1", JR.send(this$weblisketSession, "jm_getUserName_0"))
        adminEmailTextBody <- JR.toString(stringBuffer)
        adminBasicEmailInfo <- AdminEmailInfo.jnew_2(adminEmailSubject, adminEmailTextBody)
        storeAdminBasicEmailInfo <- StoreEmailInfo.jnew_3(this$modifyingStoreFrontInterface, storeManagerEmailSubject, adminEmailTextBody)
        storeAdminEmailInfo <- EmailInfo.jnew_1(storeAdminBasicEmailInfo)
        adminEmailInfo <- EmailInfo.jnew_1(adminBasicEmailInfo)
        adminUserEmailEventHandler <- JR.send(AdminUserEmailEventHandlerSingletons.jm_getInstance_0(), "jm_getInstance_2", this$abeClientInformation, UserEmailEventNameData.jstatic_STORECREATED())
        storeAdminUserEmailEventHandler <- JR.send(StoreAdminUserEmailEventHandlerSingletons.jm_getInstance_0(), "jm_getInstance_3", UserEmailEventNameData.jstatic_STORECREATED(), this$abeClientInformation, this$modifyingStoreFrontInterface)
        JR.send(storeAdminUserEmailEventHandler, "jm_receiveEmailInfo_2", UserEmailEventNameData.jstatic_STORECREATED(), storeAdminEmailInfo)
        JR.send(adminUserEmailEventHandler, "jm_receiveEmailInfo_2", UserEmailEventNameData.jstatic_STORECREATED(), adminEmailInfo)
}
JR.defineMethod(StoreFrontsRequestHelper.jclass, "jm_sendStoreCreatedEmails_0", StoreFrontsRequestHelper.jvm_sendStoreCreatedEmails_0)

StoreFrontsRequestHelper.jvm_install_0 <- function(this) {
        jcaught1 <- tryCatch({
            stringBuffer <- StringMaker.jnew_0()
            JR.send(stringBuffer, "jm_append_1", "Intall StoreFront Successfully: ")
            JR.send(stringBuffer, "jm_appendint_1", JR.send(JR.send(this$portion, "jm_getCurrent_0"), "jm_intValue_0"))
            JR.send(stringBuffer, "jm_append_1", " of ")
            JR.send(stringBuffer, "jm_appendint_1", JR.send(JR.send(this$portion, "jm_getTotal_0"), "jm_intValue_0"))
            success <- JR.toString(stringBuffer)
            JR.send(this$modifyingStoreFrontInterface, "jm_install_2", JR.send(JR.send(this$portion, "jm_getCurrent_0"), "jm_intValue_0"), JR.send(JR.send(this$portion, "jm_getTotal_0"), "jm_intValue_0"))
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGS"))) {
                JR.send(this$logUtil, "jm_putF_3", success, this, "install()")
            }
            return(success)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed to Install storefront"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "install()", e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(StoreFrontsRequestHelper.jclass, "jm_install_0", StoreFrontsRequestHelper.jvm_install_0)

StoreFrontsRequestHelper.jvm_insert_0 <- function(this) {
        jcaught1 <- tryCatch({
            success <- "Added Successfully"
            values <- JR.send(this$modifyingStoreFrontInterface, "jm_toVector_0")
            JR.send(JR.send(StoreFrontsEntityFactory.jm_getInstance_0(), "jm_getStoreFrontsEntityInstance_0"), "jm_insert_1", values)
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGS"))) {
                JR.send(this$logUtil, "jm_putF_3", success, this, "insert()")
            }
            return(success)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed to add storefront"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "insert()", e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(StoreFrontsRequestHelper.jclass, "jm_insert_0", StoreFrontsRequestHelper.jvm_insert_0)

StoreFrontsRequestHelper.jvm_delete_0 <- function(this) {
        jcaught1 <- tryCatch({
            success <- "Delete Successfully"
            JR.send(JR.send(StoreFrontsEntityFactory.jm_getInstance_0(), "jm_getStoreFrontsEntityInstance_0"), "jm_delete_1", this$storeName)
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
JR.defineMethod(StoreFrontsRequestHelper.jclass, "jm_delete_0", StoreFrontsRequestHelper.jvm_delete_0)



