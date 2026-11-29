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
# package org.allbinary.logic.communication.smtp.event

UserEmailEventNameData.jclass <- JR.newClass("UserEmailEventNameData", function() JObject.jclass, function() list(),
    list(eventNameId = 0, eventHandlerName = NULL), FALSE)
UserEmailEventNameData.jcell_userNameEvenNameHashMap <- NULL
UserEmailEventNameData.jcell_nextId <- 0
UserEmailEventNameData.jcell_INSTALLER <- NULL
UserEmailEventNameData.jcell_EXCEPTION <- NULL
UserEmailEventNameData.jcell_LOGGEDEXCEPTION <- NULL
UserEmailEventNameData.jcell_ERROR <- NULL
UserEmailEventNameData.jcell_OUTOFMEMORY <- NULL
UserEmailEventNameData.jcell_ADMINGENERATINGSTATICPAGES <- NULL
UserEmailEventNameData.jcell_STOREERROROCCURRED <- NULL
UserEmailEventNameData.jcell_STOREOUTOFMEMORY <- NULL
UserEmailEventNameData.jcell_STORECREATED <- NULL
UserEmailEventNameData.jcell_STOREOPENED <- NULL
UserEmailEventNameData.jcell_STORECLOSED <- NULL
UserEmailEventNameData.jcell_STOREGENERATINGSTATICPAGES <- NULL
UserEmailEventNameData.jcell_PRODUCTISOUT <- NULL
UserEmailEventNameData.jcell_PRODUCTISAVAILABLE <- NULL
UserEmailEventNameData.jcell_PRODUCTISOLD <- NULL
UserEmailEventNameData.jcell_PRODUCTISONSALE <- NULL
UserEmailEventNameData.jcell_PRODUCTSALEISOVER <- NULL
UserEmailEventNameData.jcell_ORDERPREPROCESSING <- NULL
UserEmailEventNameData.jcell_ORDERPROCESSING <- NULL
UserEmailEventNameData.jcell_ORDERCANCELLED <- NULL
UserEmailEventNameData.jcell_ORDERPARTIALLYSHIPPED <- NULL
UserEmailEventNameData.jcell_ORDERSHIPPED <- NULL
UserEmailEventNameData.jcell_QUOTEREQUEST <- NULL
UserEmailEventNameData.jcell_NEWPASSWORD <- NULL
UserEmailEventNameData.jclinitDone <- FALSE
UserEmailEventNameData.jclinit <- function() {
    if (!UserEmailEventNameData.jclinitDone) {
        UserEmailEventNameData.jclinitDone <<- TRUE
        UserEmailEventNameData.jcell_userNameEvenNameHashMap <<- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        UserEmailEventNameData.jcell_nextId <<- 0
        UserEmailEventNameData.jcell_INSTALLER <<- UserEmailEventNameData.jnew_1("Installer")
        UserEmailEventNameData.jcell_EXCEPTION <<- UserEmailEventNameData.jnew_1("Exception")
        UserEmailEventNameData.jcell_LOGGEDEXCEPTION <<- UserEmailEventNameData.jnew_1("Logged Exception")
        UserEmailEventNameData.jcell_ERROR <<- UserEmailEventNameData.jnew_1("Error")
        UserEmailEventNameData.jcell_OUTOFMEMORY <<- UserEmailEventNameData.jnew_1("Out Of Memory Error")
        UserEmailEventNameData.jcell_ADMINGENERATINGSTATICPAGES <<- UserEmailEventNameData.jnew_1("Admin Generating Static Pages")
        UserEmailEventNameData.jcell_STOREERROROCCURRED <<- UserEmailEventNameData.jnew_1("Store Error Occurred")
        UserEmailEventNameData.jcell_STOREOUTOFMEMORY <<- UserEmailEventNameData.jnew_1("Store Out Of Memory Error")
        UserEmailEventNameData.jcell_STORECREATED <<- UserEmailEventNameData.jnew_1("Store Created")
        UserEmailEventNameData.jcell_STOREOPENED <<- UserEmailEventNameData.jnew_1("Store Opened")
        UserEmailEventNameData.jcell_STORECLOSED <<- UserEmailEventNameData.jnew_1("Store Closed")
        UserEmailEventNameData.jcell_STOREGENERATINGSTATICPAGES <<- UserEmailEventNameData.jnew_1("Store Generating Static Pages")
        UserEmailEventNameData.jcell_PRODUCTISOUT <<- UserEmailEventNameData.jnew_1("Product Is Out")
        UserEmailEventNameData.jcell_PRODUCTISAVAILABLE <<- UserEmailEventNameData.jnew_1("Product Is Available")
        UserEmailEventNameData.jcell_PRODUCTISOLD <<- UserEmailEventNameData.jnew_1("Product Is Old")
        UserEmailEventNameData.jcell_PRODUCTISONSALE <<- UserEmailEventNameData.jnew_1("Product Is On Sale")
        UserEmailEventNameData.jcell_PRODUCTSALEISOVER <<- UserEmailEventNameData.jnew_1("Product Sale Is Over")
        UserEmailEventNameData.jcell_ORDERPREPROCESSING <<- UserEmailEventNameData.jnew_1(OrderHistoryData.jstatic_PREPROCESSING())
        UserEmailEventNameData.jcell_ORDERPROCESSING <<- UserEmailEventNameData.jnew_1(OrderHistoryData.jstatic_PROCESSING())
        UserEmailEventNameData.jcell_ORDERCANCELLED <<- UserEmailEventNameData.jnew_1(OrderHistoryData.jstatic_CANCELLED())
        UserEmailEventNameData.jcell_ORDERPARTIALLYSHIPPED <<- UserEmailEventNameData.jnew_1(OrderHistoryData.jstatic_PARTIALLYSHIPPED())
        UserEmailEventNameData.jcell_ORDERSHIPPED <<- UserEmailEventNameData.jnew_1(OrderHistoryData.jstatic_SHIPPED())
        UserEmailEventNameData.jcell_QUOTEREQUEST <<- UserEmailEventNameData.jnew_1("Quote Request")
        UserEmailEventNameData.jcell_NEWPASSWORD <<- UserEmailEventNameData.jnew_1("New Password")
    }
    invisible(NULL)
}
UserEmailEventNameData.jstatic_userNameEvenNameHashMap <- function() { UserEmailEventNameData.jclinit(); UserEmailEventNameData.jcell_userNameEvenNameHashMap }
UserEmailEventNameData.jsetstatic_userNameEvenNameHashMap <- function(jvalue) { UserEmailEventNameData.jclinit(); UserEmailEventNameData.jcell_userNameEvenNameHashMap <<- jvalue; invisible(jvalue) }
UserEmailEventNameData.jstatic_nextId <- function() { UserEmailEventNameData.jclinit(); UserEmailEventNameData.jcell_nextId }
UserEmailEventNameData.jsetstatic_nextId <- function(jvalue) { UserEmailEventNameData.jclinit(); UserEmailEventNameData.jcell_nextId <<- jvalue; invisible(jvalue) }
UserEmailEventNameData.jstatic_INSTALLER <- function() { UserEmailEventNameData.jclinit(); UserEmailEventNameData.jcell_INSTALLER }
UserEmailEventNameData.jsetstatic_INSTALLER <- function(jvalue) { UserEmailEventNameData.jclinit(); UserEmailEventNameData.jcell_INSTALLER <<- jvalue; invisible(jvalue) }
UserEmailEventNameData.jstatic_EXCEPTION <- function() { UserEmailEventNameData.jclinit(); UserEmailEventNameData.jcell_EXCEPTION }
UserEmailEventNameData.jsetstatic_EXCEPTION <- function(jvalue) { UserEmailEventNameData.jclinit(); UserEmailEventNameData.jcell_EXCEPTION <<- jvalue; invisible(jvalue) }
UserEmailEventNameData.jstatic_LOGGEDEXCEPTION <- function() { UserEmailEventNameData.jclinit(); UserEmailEventNameData.jcell_LOGGEDEXCEPTION }
UserEmailEventNameData.jsetstatic_LOGGEDEXCEPTION <- function(jvalue) { UserEmailEventNameData.jclinit(); UserEmailEventNameData.jcell_LOGGEDEXCEPTION <<- jvalue; invisible(jvalue) }
UserEmailEventNameData.jstatic_ERROR <- function() { UserEmailEventNameData.jclinit(); UserEmailEventNameData.jcell_ERROR }
UserEmailEventNameData.jsetstatic_ERROR <- function(jvalue) { UserEmailEventNameData.jclinit(); UserEmailEventNameData.jcell_ERROR <<- jvalue; invisible(jvalue) }
UserEmailEventNameData.jstatic_OUTOFMEMORY <- function() { UserEmailEventNameData.jclinit(); UserEmailEventNameData.jcell_OUTOFMEMORY }
UserEmailEventNameData.jsetstatic_OUTOFMEMORY <- function(jvalue) { UserEmailEventNameData.jclinit(); UserEmailEventNameData.jcell_OUTOFMEMORY <<- jvalue; invisible(jvalue) }
UserEmailEventNameData.jstatic_ADMINGENERATINGSTATICPAGES <- function() { UserEmailEventNameData.jclinit(); UserEmailEventNameData.jcell_ADMINGENERATINGSTATICPAGES }
UserEmailEventNameData.jsetstatic_ADMINGENERATINGSTATICPAGES <- function(jvalue) { UserEmailEventNameData.jclinit(); UserEmailEventNameData.jcell_ADMINGENERATINGSTATICPAGES <<- jvalue; invisible(jvalue) }
UserEmailEventNameData.jstatic_STOREERROROCCURRED <- function() { UserEmailEventNameData.jclinit(); UserEmailEventNameData.jcell_STOREERROROCCURRED }
UserEmailEventNameData.jsetstatic_STOREERROROCCURRED <- function(jvalue) { UserEmailEventNameData.jclinit(); UserEmailEventNameData.jcell_STOREERROROCCURRED <<- jvalue; invisible(jvalue) }
UserEmailEventNameData.jstatic_STOREOUTOFMEMORY <- function() { UserEmailEventNameData.jclinit(); UserEmailEventNameData.jcell_STOREOUTOFMEMORY }
UserEmailEventNameData.jsetstatic_STOREOUTOFMEMORY <- function(jvalue) { UserEmailEventNameData.jclinit(); UserEmailEventNameData.jcell_STOREOUTOFMEMORY <<- jvalue; invisible(jvalue) }
UserEmailEventNameData.jstatic_STORECREATED <- function() { UserEmailEventNameData.jclinit(); UserEmailEventNameData.jcell_STORECREATED }
UserEmailEventNameData.jsetstatic_STORECREATED <- function(jvalue) { UserEmailEventNameData.jclinit(); UserEmailEventNameData.jcell_STORECREATED <<- jvalue; invisible(jvalue) }
UserEmailEventNameData.jstatic_STOREOPENED <- function() { UserEmailEventNameData.jclinit(); UserEmailEventNameData.jcell_STOREOPENED }
UserEmailEventNameData.jsetstatic_STOREOPENED <- function(jvalue) { UserEmailEventNameData.jclinit(); UserEmailEventNameData.jcell_STOREOPENED <<- jvalue; invisible(jvalue) }
UserEmailEventNameData.jstatic_STORECLOSED <- function() { UserEmailEventNameData.jclinit(); UserEmailEventNameData.jcell_STORECLOSED }
UserEmailEventNameData.jsetstatic_STORECLOSED <- function(jvalue) { UserEmailEventNameData.jclinit(); UserEmailEventNameData.jcell_STORECLOSED <<- jvalue; invisible(jvalue) }
UserEmailEventNameData.jstatic_STOREGENERATINGSTATICPAGES <- function() { UserEmailEventNameData.jclinit(); UserEmailEventNameData.jcell_STOREGENERATINGSTATICPAGES }
UserEmailEventNameData.jsetstatic_STOREGENERATINGSTATICPAGES <- function(jvalue) { UserEmailEventNameData.jclinit(); UserEmailEventNameData.jcell_STOREGENERATINGSTATICPAGES <<- jvalue; invisible(jvalue) }
UserEmailEventNameData.jstatic_PRODUCTISOUT <- function() { UserEmailEventNameData.jclinit(); UserEmailEventNameData.jcell_PRODUCTISOUT }
UserEmailEventNameData.jsetstatic_PRODUCTISOUT <- function(jvalue) { UserEmailEventNameData.jclinit(); UserEmailEventNameData.jcell_PRODUCTISOUT <<- jvalue; invisible(jvalue) }
UserEmailEventNameData.jstatic_PRODUCTISAVAILABLE <- function() { UserEmailEventNameData.jclinit(); UserEmailEventNameData.jcell_PRODUCTISAVAILABLE }
UserEmailEventNameData.jsetstatic_PRODUCTISAVAILABLE <- function(jvalue) { UserEmailEventNameData.jclinit(); UserEmailEventNameData.jcell_PRODUCTISAVAILABLE <<- jvalue; invisible(jvalue) }
UserEmailEventNameData.jstatic_PRODUCTISOLD <- function() { UserEmailEventNameData.jclinit(); UserEmailEventNameData.jcell_PRODUCTISOLD }
UserEmailEventNameData.jsetstatic_PRODUCTISOLD <- function(jvalue) { UserEmailEventNameData.jclinit(); UserEmailEventNameData.jcell_PRODUCTISOLD <<- jvalue; invisible(jvalue) }
UserEmailEventNameData.jstatic_PRODUCTISONSALE <- function() { UserEmailEventNameData.jclinit(); UserEmailEventNameData.jcell_PRODUCTISONSALE }
UserEmailEventNameData.jsetstatic_PRODUCTISONSALE <- function(jvalue) { UserEmailEventNameData.jclinit(); UserEmailEventNameData.jcell_PRODUCTISONSALE <<- jvalue; invisible(jvalue) }
UserEmailEventNameData.jstatic_PRODUCTSALEISOVER <- function() { UserEmailEventNameData.jclinit(); UserEmailEventNameData.jcell_PRODUCTSALEISOVER }
UserEmailEventNameData.jsetstatic_PRODUCTSALEISOVER <- function(jvalue) { UserEmailEventNameData.jclinit(); UserEmailEventNameData.jcell_PRODUCTSALEISOVER <<- jvalue; invisible(jvalue) }
UserEmailEventNameData.jstatic_ORDERPREPROCESSING <- function() { UserEmailEventNameData.jclinit(); UserEmailEventNameData.jcell_ORDERPREPROCESSING }
UserEmailEventNameData.jsetstatic_ORDERPREPROCESSING <- function(jvalue) { UserEmailEventNameData.jclinit(); UserEmailEventNameData.jcell_ORDERPREPROCESSING <<- jvalue; invisible(jvalue) }
UserEmailEventNameData.jstatic_ORDERPROCESSING <- function() { UserEmailEventNameData.jclinit(); UserEmailEventNameData.jcell_ORDERPROCESSING }
UserEmailEventNameData.jsetstatic_ORDERPROCESSING <- function(jvalue) { UserEmailEventNameData.jclinit(); UserEmailEventNameData.jcell_ORDERPROCESSING <<- jvalue; invisible(jvalue) }
UserEmailEventNameData.jstatic_ORDERCANCELLED <- function() { UserEmailEventNameData.jclinit(); UserEmailEventNameData.jcell_ORDERCANCELLED }
UserEmailEventNameData.jsetstatic_ORDERCANCELLED <- function(jvalue) { UserEmailEventNameData.jclinit(); UserEmailEventNameData.jcell_ORDERCANCELLED <<- jvalue; invisible(jvalue) }
UserEmailEventNameData.jstatic_ORDERPARTIALLYSHIPPED <- function() { UserEmailEventNameData.jclinit(); UserEmailEventNameData.jcell_ORDERPARTIALLYSHIPPED }
UserEmailEventNameData.jsetstatic_ORDERPARTIALLYSHIPPED <- function(jvalue) { UserEmailEventNameData.jclinit(); UserEmailEventNameData.jcell_ORDERPARTIALLYSHIPPED <<- jvalue; invisible(jvalue) }
UserEmailEventNameData.jstatic_ORDERSHIPPED <- function() { UserEmailEventNameData.jclinit(); UserEmailEventNameData.jcell_ORDERSHIPPED }
UserEmailEventNameData.jsetstatic_ORDERSHIPPED <- function(jvalue) { UserEmailEventNameData.jclinit(); UserEmailEventNameData.jcell_ORDERSHIPPED <<- jvalue; invisible(jvalue) }
UserEmailEventNameData.jstatic_QUOTEREQUEST <- function() { UserEmailEventNameData.jclinit(); UserEmailEventNameData.jcell_QUOTEREQUEST }
UserEmailEventNameData.jsetstatic_QUOTEREQUEST <- function(jvalue) { UserEmailEventNameData.jclinit(); UserEmailEventNameData.jcell_QUOTEREQUEST <<- jvalue; invisible(jvalue) }
UserEmailEventNameData.jstatic_NEWPASSWORD <- function() { UserEmailEventNameData.jclinit(); UserEmailEventNameData.jcell_NEWPASSWORD }
UserEmailEventNameData.jsetstatic_NEWPASSWORD <- function(jvalue) { UserEmailEventNameData.jclinit(); UserEmailEventNameData.jcell_NEWPASSWORD <<- jvalue; invisible(jvalue) }

UserEmailEventNameData.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

UserEmailEventNameData.jinit_1 <- function(this, eventHandlerName) {
    JObject.jinit_0(this)
    UserEmailEventNameData.jfields(this)
        this$eventHandlerName <- eventHandlerName
        JR.send(this, "jm_initNextId_0")
        JR.send(UserEmailEventNameData.jstatic_userNameEvenNameHashMap(), "jm_put_2", this$eventHandlerName, this)
    invisible(this)
}
UserEmailEventNameData.jnew_1 <- function(jp1) { this <- JR.newObject(UserEmailEventNameData.jclass); UserEmailEventNameData.jinit_1(this, jp1); this }

UserEmailEventNameData.jvm_initNextId_0 <- function(this) {
        this$eventNameId <- UserEmailEventNameData.jstatic_nextId()
        UserEmailEventNameData.jsetstatic_nextId(JR.i32(UserEmailEventNameData.jstatic_nextId() + 1))
}
JR.defineMethod(UserEmailEventNameData.jclass, "jm_initNextId_0", UserEmailEventNameData.jvm_initNextId_0)

UserEmailEventNameData.jvm_isEvent_1 <- function(this, userEmailEventNameString) {
        return(JR.send(UserEmailEventNameData.jstatic_userNameEvenNameHashMap(), "jm_containsKey_1", userEmailEventNameString))
}
JR.defineMethod(UserEmailEventNameData.jclass, "jm_isEvent_1", UserEmailEventNameData.jvm_isEvent_1)

UserEmailEventNameData.jm_getInstance_1 <- function(userEmailEventNameString) {
        userEmailEventNameData <- JR.send(UserEmailEventNameData.jstatic_userNameEvenNameHashMap(), "jm_get_1", userEmailEventNameString)
        if (is.null(userEmailEventNameData)) {
            JR.throw(Exception.jnew_0())
        } else {
            return(userEmailEventNameData)
        }
}

UserEmailEventNameData.jvm_toString_0 <- function(this) {
        return(this$eventHandlerName)
}
JR.defineMethod(UserEmailEventNameData.jclass, "jm_toString_0", UserEmailEventNameData.jvm_toString_0)



