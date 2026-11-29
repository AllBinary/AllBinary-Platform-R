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

QuoteHelper.jclass <- JR.newClass("QuoteHelper", function() BasicTable.jclass, function() list(),
    list(logUtil = NULL, abeClientInformation = NULL, weblisketSession = NULL, storeFrontInterface = NULL, portion = NULL), FALSE)
QuoteHelper.jclinitDone <- FALSE
QuoteHelper.jclinit <- function() {
    if (!QuoteHelper.jclinitDone) {
        QuoteHelper.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

QuoteHelper.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$abeClientInformation <- ServiceClientInformationInterfaceFactory.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

QuoteHelper.jinit_2 <- function(this, hashMap, pageContext) {
    BasicTable.jinit_0(this)
    QuoteHelper.jfields(this)
        storeName <- JR.send(hashMap, "jm_get_1", JR.get(StoreFrontData.jm_getInstance_0(), "NAME"))
        if (!is.null(storeName)) {
            this$storeFrontInterface <- StoreFrontFactory.jm_getInstance_1(storeName)
        } else {
            this$storeFrontInterface <- StoreFront.jnew_0()
        }
        this$weblisketSession <- WeblisketSession.jnew_2(hashMap, pageContext)
        this$portion <- Portion.jnew_1(hashMap)
    invisible(this)
}
QuoteHelper.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(QuoteHelper.jclass); QuoteHelper.jinit_2(this, jp1, jp2); this }

QuoteHelper.jvm_emailUser_1 <- function(this, quoteRequest) {
        user <- JR.send(UserEntityFactory.jm_getInstance_0(), "jm_getUser_1", JR.send(quoteRequest, "jm_getUserName_0"))
        userEmailSubject <- "Quote Request Receipt"
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", "This is just a verification email. ")
        JR.send(stringBuffer, "jm_append_1", "We usually respond to quote request within 24 hours.")
        JR.send(stringBuffer, "jm_append_1", "\n\nThank You For Your Business.")
        userEmailTextBody <- JR.toString(stringBuffer)
        basicEmailInfo <- StoreEmailInfo.jnew_3(this$storeFrontInterface, userEmailSubject, userEmailTextBody)
        emailInfo <- EmailInfo.jnew_1(basicEmailInfo)
        userEmailEventHandler <- JR.send(UserEmailEventHandlerSingletons.jm_getInstance_0(), "jm_getInstance_3", this$abeClientInformation, UserEmailEventNameData.jstatic_QUOTEREQUEST(), user)
        JR.send(userEmailEventHandler, "jm_receiveEmailInfo_2", UserEmailEventNameData.jstatic_QUOTEREQUEST(), emailInfo)
}
JR.defineMethod(QuoteHelper.jclass, "jm_emailUser_1", QuoteHelper.jvm_emailUser_1)

QuoteHelper.jvm_emailAdmins_1 <- function(this, quoteRequest) {
        adminEmailSubject <- "Quote Request"
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", "\nUserName: ")
        JR.send(stringBuffer, "jm_append_1", JR.send(quoteRequest, "jm_getUserName_0"))
        JR.send(stringBuffer, "jm_append_1", "\nProject Info: \n")
        JR.send(stringBuffer, "jm_append_1", JR.send(quoteRequest, "jm_getProjectInfo_0"))
        JR.send(stringBuffer, "jm_append_1", "\nUser Comments: \n")
        JR.send(stringBuffer, "jm_append_1", JR.send(quoteRequest, "jm_getUserComments_0"))
        JR.send(stringBuffer, "jm_append_1", "\nBudget: \n")
        JR.send(stringBuffer, "jm_append_1", JR.send(quoteRequest, "jm_getBudget_0"))
        JR.send(stringBuffer, "jm_append_1", "\nTime Frame: \n")
        JR.send(stringBuffer, "jm_append_1", JR.send(quoteRequest, "jm_getTimeFrame_0"))
        JR.send(stringBuffer, "jm_append_1", "\nComments: \n")
        JR.send(stringBuffer, "jm_append_1", JR.send(quoteRequest, "jm_getComments_0"))
        adminEmailTextBody <- JR.toString(stringBuffer)
        basicEmailInfo <- StoreEmailInfo.jnew_3(this$storeFrontInterface, adminEmailSubject, adminEmailTextBody)
        emailInfo <- EmailInfo.jnew_1(basicEmailInfo)
        storeAdminUserEmailEventHandler <- JR.send(AdminUserEmailEventHandlerSingletons.jm_getInstance_0(), "jm_getInstance_2", this$abeClientInformation, UserEmailEventNameData.jstatic_QUOTEREQUEST())
        adminUserEmailEventHandler <- JR.send(StoreAdminUserEmailEventHandlerSingletons.jm_getInstance_0(), "jm_getInstance_3", UserEmailEventNameData.jstatic_QUOTEREQUEST(), this$abeClientInformation, this$storeFrontInterface)
        JR.send(storeAdminUserEmailEventHandler, "jm_receiveEmailInfo_2", UserEmailEventNameData.jstatic_QUOTEREQUEST(), emailInfo)
        JR.send(adminUserEmailEventHandler, "jm_receiveEmailInfo_2", UserEmailEventNameData.jstatic_QUOTEREQUEST(), emailInfo)
}
JR.defineMethod(QuoteHelper.jclass, "jm_emailAdmins_1", QuoteHelper.jvm_emailAdmins_1)

QuoteHelper.jvm_email_0 <- function(this) {
        jcaught1 <- tryCatch({
            quoteRequestEntity <- JR.send(QuoteRequestEntityFactory.jm_getInstance_0(), "jm_getQuoteRequestEntityInstance_0")
            userName <- JR.send(this$weblisketSession, "jm_getUserName_0")
            vector <- JR.send(quoteRequestEntity, "jm_getIds_1", userName)
            id <- 0
            size <- JR.send(vector, "jm_size_0")
            {
                index <- 0
                while (index < size) {
                nextId <- JR.send((JR.send(vector, "jm_get_1", index)), "jm_intValue_0")
                if (id < nextId) {
                    id <- nextId
                }
                    index <- JR.i32(index + 1)
                }
            }
            quoteRequest <- JR.send(quoteRequestEntity, "jm_get_2", userName, id)
            if (!is.null(quoteRequest)) {
                JR.send(this, "jm_emailUser_1", quoteRequest)
                JR.send(this, "jm_emailAdmins_1", quoteRequest)
                return("Thank You For Your Business.<p/>")
            } else {
                JR.throw(Exception.jnew_1("No Quote Request"))
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "EMAILLOGGINGERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "FAILURE"), this, "email", e)
            }
            return("Thank You For Your Business.<p>")
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(QuoteHelper.jclass, "jm_email_0", QuoteHelper.jvm_email_0)

QuoteHelper.jvm_drop_0 <- function(this) {
        jcaught1 <- tryCatch({
            success <- JR.send(JR.send(QuoteRequestEntityFactory.jm_getInstance_0(), "jm_getQuoteRequestEntityInstance_0"), "jm_dropTable_0")
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGS"))) {
                JR.send(this$logUtil, "jm_putF_3", success, this, JR.get(this$commonStrings, "DROP"))
            }
            return(success)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed to drop QuoteRequest table"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "DROP"), e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(QuoteHelper.jclass, "jm_drop_0", QuoteHelper.jvm_drop_0)

QuoteHelper.jvm_create_0 <- function(this) {
        jcaught1 <- tryCatch({
            success <- JR.send(JR.send(QuoteRequestEntityFactory.jm_getInstance_0(), "jm_getQuoteRequestEntityInstance_0"), "jm_createTable_0")
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGS"))) {
                JR.send(this$logUtil, "jm_putF_3", success, this, "create()")
            }
            return(success)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed to create new QuoteRequest table"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "create()", e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(QuoteHelper.jclass, "jm_create_0", QuoteHelper.jvm_create_0)

QuoteHelper.jvm_restore_0 <- function(this) {
        jcaught1 <- tryCatch({
            success <- "Restore Successful"
            result <- JR.send(AbSqlTableUtil.jm_getInstance_0(), "jm_restoreTable_2", JR.send(QuoteRequestEntityFactory.jm_getInstance_0(), "jm_getQuoteRequestEntityInstance_0"), this$portion)
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGS"))) {
                JR.send(this$logUtil, "jm_putF_3", success, this, "restore()")
            }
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
JR.defineMethod(QuoteHelper.jclass, "jm_restore_0", QuoteHelper.jvm_restore_0)

QuoteHelper.jvm_backup_0 <- function(this) {
        jcaught1 <- tryCatch({
            success <- "Restore Successful"
            result <- JR.send(AbSqlTableUtil.jm_getInstance_0(), "jm_backupTable_1", JR.send(QuoteRequestEntityFactory.jm_getInstance_0(), "jm_getQuoteRequestEntityInstance_0"))
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGS"))) {
                JR.send(this$logUtil, "jm_putF_3", success, this, "backup()")
            }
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
JR.defineMethod(QuoteHelper.jclass, "jm_backup_0", QuoteHelper.jvm_backup_0)



