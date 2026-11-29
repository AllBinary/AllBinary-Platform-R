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
# package org.allbinary.business.installer

#Warning you must have sql root access
InitDbCrypted.jclass <- JR.newClass("InitDbCrypted", function() AbDatabaseManagement.jclass, function() list(),
    list(logUtil = NULL, userDbInitInfo = NULL, inventoryDbInitInfo = NULL, historyDbInitInfo = NULL, staticpagesDbInitInfo = NULL, logDbInitInfo = NULL, SQL_FILE = NULL), FALSE)
InitDbCrypted.jclinitDone <- FALSE
InitDbCrypted.jclinit <- function() {
    if (!InitDbCrypted.jclinitDone) {
        InitDbCrypted.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

InitDbCrypted.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    this$SQL_FILE <- "initWeblisket.sql"
    invisible(NULL)
}

InitDbCrypted.jinit_1 <- function(this, databaseConnectionInfoInterface) {
        AbDatabaseManagement.jinit_1(this, databaseConnectionInfoInterface)
        InitDbCrypted.jfields(this)
    invisible(this)
}
InitDbCrypted.jnew_1 <- function(jp1) { this <- JR.newObject(InitDbCrypted.jclass); InitDbCrypted.jinit_1(this, jp1); this }

InitDbCrypted.jvm_addUsers_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, this$METHOD_ADD_USERS)
            this$userDbInitInfo <- UserDbInitInfo.jnew_0()
            this$inventoryDbInitInfo <- InventoryDbInitInfo.jnew_0()
            this$historyDbInitInfo <- HistoryDbInitInfo.jnew_0()
            this$staticpagesDbInitInfo <- StaticPagesDbInitInfo.jnew_0()
            this$logDbInitInfo <- LogDbInitInfo.jnew_0()
            CUSTOMERDB <- JR.send(this$userDbInitInfo, "jm_getName_0")
            CUSTOMERDBUSER <- JR.send(this$userDbInitInfo, "jm_getUserName_0")
            CUSTOMERDBPASSWORD <- JR.send(this$userDbInitInfo, "jm_getPassword_0")
            if (!JR.send(this, "jm_addDbUser_3", CUSTOMERDB, CUSTOMERDBUSER, CUSTOMERDBPASSWORD)) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(this$UNABLE_TO_CREATE_USER), JR.str(CUSTOMERDBUSER)), this, this$METHOD_ADD_USERS)
                return(FALSE)
            }
            INVENTORYDB <- JR.send(this$inventoryDbInitInfo, "jm_getName_0")
            INVENTORYDBUSER <- JR.send(this$inventoryDbInitInfo, "jm_getUserName_0")
            INVENTORYDBPASSWORD <- JR.send(this$inventoryDbInitInfo, "jm_getPassword_0")
            if (!JR.send(this, "jm_addDbUser_3", INVENTORYDB, INVENTORYDBUSER, INVENTORYDBPASSWORD)) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(this$UNABLE_TO_CREATE_USER), JR.str(INVENTORYDBUSER)), this, this$METHOD_ADD_USERS)
                return(FALSE)
            }
            HISTORYDB <- JR.send(this$historyDbInitInfo, "jm_getName_0")
            HISTORYDBUSER <- JR.send(this$historyDbInitInfo, "jm_getUserName_0")
            HISTORYDBPASSWORD <- JR.send(this$historyDbInitInfo, "jm_getPassword_0")
            if (!JR.send(this, "jm_addDbUser_3", HISTORYDB, HISTORYDBUSER, HISTORYDBPASSWORD)) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(this$UNABLE_TO_CREATE_USER), JR.str(HISTORYDBUSER)), this, this$METHOD_ADD_USERS)
                return(FALSE)
            }
            STATICPAGESDB <- JR.send(this$staticpagesDbInitInfo, "jm_getName_0")
            STATICPAGESDBUSER <- JR.send(this$staticpagesDbInitInfo, "jm_getUserName_0")
            STATICPAGESDBPASSWORD <- JR.send(this$staticpagesDbInitInfo, "jm_getPassword_0")
            if (!JR.send(this, "jm_addDbUser_3", STATICPAGESDB, STATICPAGESDBUSER, STATICPAGESDBPASSWORD)) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(this$UNABLE_TO_CREATE_USER), JR.str(STATICPAGESDBUSER)), this, this$METHOD_ADD_USERS)
                return(FALSE)
            }
            LOGDB <- JR.send(this$logDbInitInfo, "jm_getName_0")
            LOGDBUSER <- JR.send(this$logDbInitInfo, "jm_getUserName_0")
            LOGDBPASSWORD <- JR.send(this$logDbInitInfo, "jm_getPassword_0")
            if (!JR.send(this, "jm_addDbUser_3", LOGDB, LOGDBUSER, LOGDBPASSWORD)) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(this$UNABLE_TO_CREATE_USER), JR.str(LOGDBUSER)), this, this$METHOD_ADD_USERS)
                return(FALSE)
            }
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "END"), this, this$METHOD_ADD_USERS)
            return(TRUE)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, this$METHOD_ADD_USERS, e)
            return(TRUE)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(InitDbCrypted.jclass, "jm_addUsers_0", InitDbCrypted.jvm_addUsers_0)

InitDbCrypted.jvm_addDatabases_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, this$METHOD_ADD_DATABASES)
            this$userDbInitInfo <- UserDbInitInfo.jnew_0()
            this$inventoryDbInitInfo <- InventoryDbInitInfo.jnew_0()
            this$historyDbInitInfo <- HistoryDbInitInfo.jnew_0()
            this$staticpagesDbInitInfo <- StaticPagesDbInitInfo.jnew_0()
            this$logDbInitInfo <- LogDbInitInfo.jnew_0()
            CUSTOMERDB <- JR.send(this$userDbInitInfo, "jm_getName_0")
            if (!JR.send(this, "jm_addDb_1", CUSTOMERDB)) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(this$UNABLE_TO_CREATE_DATABASE), JR.str(CUSTOMERDB)), this, this$METHOD_ADD_DATABASES)
                return(FALSE)
            }
            INVENTORYDB <- JR.send(this$inventoryDbInitInfo, "jm_getName_0")
            if (!JR.send(this, "jm_addDb_1", INVENTORYDB)) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(this$UNABLE_TO_CREATE_DATABASE), JR.str(INVENTORYDB)), this, this$METHOD_ADD_DATABASES)
                return(FALSE)
            }
            HISTORYDB <- JR.send(this$historyDbInitInfo, "jm_getName_0")
            if (!JR.send(this, "jm_addDb_1", HISTORYDB)) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(this$UNABLE_TO_CREATE_DATABASE), JR.str(HISTORYDB)), this, this$METHOD_ADD_DATABASES)
                return(FALSE)
            }
            STATICPAGESDB <- JR.send(this$staticpagesDbInitInfo, "jm_getName_0")
            if (!JR.send(this, "jm_addDb_1", STATICPAGESDB)) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(this$UNABLE_TO_CREATE_DATABASE), JR.str(STATICPAGESDB)), this, this$METHOD_ADD_DATABASES)
                return(FALSE)
            }
            LOGDB <- JR.send(this$logDbInitInfo, "jm_getName_0")
            if (!JR.send(this, "jm_addDb_1", LOGDB)) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(this$UNABLE_TO_CREATE_DATABASE), JR.str(LOGDB)), this, this$METHOD_ADD_DATABASES)
                return(FALSE)
            }
            file <- JR.send(FileFactory.jm_getInstance_0(), "jm_getInstance_1", this$SQL_FILE)
            JR.send(file, "jm_createNewFile_0")
            idOutData <- JR.send(DataOutputStreamFactory.jm_getInstance_0(), "jm_getInstanceForAbFile_1", file)
            JR.send(idOutData, "jm_writeBytes_1", JR.toString(this$sqlCommandLog))
            return(TRUE)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, this$METHOD_ADD_DATABASES, e)
            return(TRUE)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(InitDbCrypted.jclass, "jm_addDatabases_0", InitDbCrypted.jvm_addDatabases_0)

InitDbCrypted.jvm_addTables_0 <- function(this) {
        jcaught1 <- tryCatch({
            stringBuffer <- StringMaker.jnew_0()
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, this$METHOD_ADD_TABLES)
            JR.send(stringBuffer, "jm_append_1", JR.send(UserEntityFactory.jm_getInstance_0(), "jm_createTable_0"))
            JR.send(stringBuffer, "jm_append_1", JR.send(JR.send(StoreFrontsEntityFactory.jm_getInstance_0(), "jm_getStoreFrontsEntityInstance_0"), "jm_createTable_0"))
            JR.send(stringBuffer, "jm_append_1", JR.send(JR.send(BillingAddressesEntityFactory.jm_getInstance_0(), "jm_getInstance_1", JR.get(this$stringUtil, "EMPTY_STRING")), "jm_createTable_0"))
            JR.send(stringBuffer, "jm_append_1", JR.send(JR.send(ShippingAddressesEntityFactory.jm_getInstance_0(), "jm_getInstance_1", JR.get(this$stringUtil, "EMPTY_STRING")), "jm_createTable_0"))
            JR.send(stringBuffer, "jm_append_1", JR.send(JR.send(PaymentEntityFactory.jm_getInstance_0(), "jm_getPaymentEntityInstance_0"), "jm_createTable_0"))
            JR.send(stringBuffer, "jm_append_1", JR.send(JR.send(QuoteRequestEntityFactory.jm_getInstance_0(), "jm_getQuoteRequestEntityInstance_0"), "jm_createTable_0"))
            JR.send(stringBuffer, "jm_append_1", JR.send(OrderHistoryEntityFactory.jm_getInstance_0(), "jm_createTable_0"))
            JR.send(stringBuffer, "jm_append_1", JR.send(OrderItemsEntityFactory.jm_getInstance_0(), "jm_createTable_0"))
            JR.send(stringBuffer, "jm_append_1", JR.send(JR.send(TransactionEntityFactory.jm_getInstance_0(), "jm_getTransactionEntityInstance_0"), "jm_createTable_0"))
            JR.send(stringBuffer, "jm_append_1", JR.send(JR.send(TransactionResultEntityFactory.jm_getInstance_0(), "jm_getTransactionResultEntityInstance_0"), "jm_createTable_0"))
            JR.send(stringBuffer, "jm_append_1", JR.send(PaymentGatewayEntityFactory.jm_getInstance_0(), "jm_createTable_0"))
            JR.send(stringBuffer, "jm_append_1", JR.send(JR.send(InventoryEntityFactory.jm_getInstance_0(), "jm_getInventoryEntityInstance_0"), "jm_createTable_0"))
            JR.send(stringBuffer, "jm_append_1", JR.send(InitInfoEntity.jnew_0(), "jm_createTable_0"))
            JR.send(stringBuffer, "jm_append_1", JR.send(JR.send(LogTableEntityFactory.jm_getInstance_0(), "jm_getLogTableEntityInstance_0"), "jm_createTable_0"))
            JR.send(stringBuffer, "jm_append_1", JR.send(JR.send(StaticPagesEntityFactory.jm_getInstance_0(), "jm_getStaticPagesEntityInstance_0"), "jm_createTable_0"))
            JR.send(stringBuffer, "jm_append_1", JR.send(TransformInfoEntityBuilder.jm_getInstance_0(), "jm_createTable_0"))
            JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(this$ADD_TABLES_RESULTS_LABEL), JR.str(JR.toString(stringBuffer))), this, this$METHOD_ADD_TABLES)
            return(TRUE)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, this$METHOD_ADD_TABLES, e)
            return(FALSE)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(InitDbCrypted.jclass, "jm_addTables_0", InitDbCrypted.jvm_addTables_0)



