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
# package org.allbinary.business.user.commerce.money.payment.gateway.transaction

PaymentTransactionKeysFactory.jclass <- JR.newClass("PaymentTransactionKeysFactory", function() JObject.jclass, function() list(),
    list(TRXTYPE = NULL, TENDER = NULL, ACCT = NULL, EXPDATE = NULL, AMT = NULL, AUTHCODE = NULL, MICR = NULL, CHECKNUM = NULL, NAME = NULL, STREET = NULL, CITY = NULL, STATE = NULL, ZIP = NULL, DL = NULL, EMAIL = NULL, COMMENT1 = NULL, COMMENT2 = NULL, ORIGID = NULL, PONUM = NULL, DESC = NULL, DESC1TO4 = NULL, INVNUM = NULL, SHIPTOZIP = NULL, SWIPE = NULL, TAXAMT = NULL, COMMCARD = NULL, DUTYAMT = NULL, FRIEGHTAMT = NULL, ORDERDATE = NULL, TAXEXEMPT = NULL, COUNTRYCODE = NULL, CUSTCODE = NULL, CVV2 = NULL, ABA = NULL, ACCTTYPE = NULL, DISCOUNT = NULL, FIRSTNAME = NULL, LASTNAME = NULL, SHIPFROMZIP = NULL, PRENOTE = NULL, CHKTYPE = NULL, DOB = NULL, PHONENUM = NULL, SS = NULL, COMPANYNAME = NULL, COUNTRY = NULL, FREIGHTAMT = NULL, SHIPTOCITY = NULL, SHIPTOFIRSTNAME = NULL, SHIPTOLASTNAME = NULL, SHIPTOSTATE = NULL, SHIPTOSTREET = NULL, SPECIAL1 = NULL, SPECIAL2 = NULL, SPECIAL3 = NULL, PARTNER = NULL, VENDOR = NULL, USER = NULL, PWD = NULL, CHKNUM = NULL, AVSADDR = NULL, AVSZIP = NULL, PNREF = NULL, RESPMSG = NULL, RESULT = NULL, ORIGRESULT = NULL, STATUS = NULL, FRAUDCODE = NULL, FRAUDMSG = NULL, ERRCODE = NULL, SCORE = NULL, REASON1 = NULL, REASON2 = NULL, REASON3 = NULL, EXCEPTION1 = NULL, EXCEPTION2 = NULL, EXCEPTION3 = NULL, EXCEPTION4 = NULL, EXCEPTION5 = NULL, EXCEPTION6 = NULL, EXCEPTION7 = NULL), FALSE)
PaymentTransactionKeysFactory.jcell_instance <- NULL
PaymentTransactionKeysFactory.jclinitDone <- FALSE
PaymentTransactionKeysFactory.jclinit <- function() {
    if (!PaymentTransactionKeysFactory.jclinitDone) {
        PaymentTransactionKeysFactory.jclinitDone <<- TRUE
        PaymentTransactionKeysFactory.jcell_instance <<- PaymentTransactionKeysFactory.jnew_0()
    }
    invisible(NULL)
}
PaymentTransactionKeysFactory.jstatic_instance <- function() { PaymentTransactionKeysFactory.jclinit(); PaymentTransactionKeysFactory.jcell_instance }
PaymentTransactionKeysFactory.jsetstatic_instance <- function(jvalue) { PaymentTransactionKeysFactory.jclinit(); PaymentTransactionKeysFactory.jcell_instance <<- jvalue; invisible(jvalue) }

PaymentTransactionKeysFactory.jfields <- function(this) {
    this$TRXTYPE <- PaymentTransactionKeys.jnew_1("TRXTYPE")
    this$TENDER <- PaymentTransactionKeys.jnew_1("TENDER")
    this$ACCT <- PaymentTransactionKeys.jnew_1("ACCT")
    this$EXPDATE <- PaymentTransactionKeys.jnew_1("EXPDATE")
    this$AMT <- PaymentTransactionKeys.jnew_1("AMT")
    this$AUTHCODE <- PaymentTransactionKeys.jnew_1("AUTHCODE")
    this$MICR <- PaymentTransactionKeys.jnew_1("MICR")
    this$CHECKNUM <- PaymentTransactionKeys.jnew_1("CHECKNUM")
    this$NAME <- PaymentTransactionKeys.jnew_1("NAME")
    this$STREET <- PaymentTransactionKeys.jnew_1("STREET")
    this$CITY <- PaymentTransactionKeys.jnew_1("CITY")
    this$STATE <- PaymentTransactionKeys.jnew_1("STATE")
    this$ZIP <- PaymentTransactionKeys.jnew_1("ZIP")
    this$DL <- PaymentTransactionKeys.jnew_1("DL")
    this$EMAIL <- PaymentTransactionKeys.jnew_1("EMAIL")
    this$COMMENT1 <- PaymentTransactionKeys.jnew_1("COMMENT1")
    this$COMMENT2 <- PaymentTransactionKeys.jnew_1("COMMENT2")
    this$ORIGID <- PaymentTransactionKeys.jnew_1("ORIGID")
    this$PONUM <- PaymentTransactionKeys.jnew_1("PONUM")
    this$DESC <- PaymentTransactionKeys.jnew_1("PaymentTransactionDESC")
    this$DESC1TO4 <- PaymentTransactionKeys.jnew_1("DESC1TO4")
    this$INVNUM <- PaymentTransactionKeys.jnew_1("INVNUM")
    this$SHIPTOZIP <- PaymentTransactionKeys.jnew_1("SHIPTOZIP")
    this$SWIPE <- PaymentTransactionKeys.jnew_1("SWIPE")
    this$TAXAMT <- PaymentTransactionKeys.jnew_1("TAXAMT")
    this$COMMCARD <- PaymentTransactionKeys.jnew_1("COMMCARD")
    this$DUTYAMT <- PaymentTransactionKeys.jnew_1("DUTYAMT")
    this$FRIEGHTAMT <- PaymentTransactionKeys.jnew_1("FRIEGHTAMT")
    this$ORDERDATE <- PaymentTransactionKeys.jnew_1("ORDERDATE")
    this$TAXEXEMPT <- PaymentTransactionKeys.jnew_1("TAXEXEMPT")
    this$COUNTRYCODE <- PaymentTransactionKeys.jnew_1("COUNTRYCODE")
    this$CUSTCODE <- PaymentTransactionKeys.jnew_1("CUSTCODE")
    this$CVV2 <- PaymentTransactionKeys.jnew_1("CVV2")
    this$ABA <- PaymentTransactionKeys.jnew_1("ABA")
    this$ACCTTYPE <- PaymentTransactionKeys.jnew_1("ACCTTYPE")
    this$DISCOUNT <- PaymentTransactionKeys.jnew_1("DISCOUNT")
    this$FIRSTNAME <- PaymentTransactionKeys.jnew_1("FIRSTNAME")
    this$LASTNAME <- PaymentTransactionKeys.jnew_1("LASNAME")
    this$SHIPFROMZIP <- PaymentTransactionKeys.jnew_1("SHIPFROMZIP")
    this$PRENOTE <- PaymentTransactionKeys.jnew_1("PRENOTE")
    this$CHKTYPE <- PaymentTransactionKeys.jnew_1("CHKTYPE")
    this$DOB <- PaymentTransactionKeys.jnew_1("DOB")
    this$PHONENUM <- PaymentTransactionKeys.jnew_1("PHONENUM")
    this$SS <- PaymentTransactionKeys.jnew_1("SS")
    this$COMPANYNAME <- PaymentTransactionKeys.jnew_1("COMPANYNAME")
    this$COUNTRY <- PaymentTransactionKeys.jnew_1("COUNTRY")
    this$FREIGHTAMT <- PaymentTransactionKeys.jnew_1("FREIGHTAMT")
    this$SHIPTOCITY <- PaymentTransactionKeys.jnew_1("SHIPTOCITY")
    this$SHIPTOFIRSTNAME <- PaymentTransactionKeys.jnew_1("SHIPTOFIRSTNAME")
    this$SHIPTOLASTNAME <- PaymentTransactionKeys.jnew_1("SHIPTOLASTNAME")
    this$SHIPTOSTATE <- PaymentTransactionKeys.jnew_1("SHIPTOSTATE")
    this$SHIPTOSTREET <- PaymentTransactionKeys.jnew_1("SHIPTOSTREET")
    this$SPECIAL1 <- PaymentTransactionKeys.jnew_1("SPECIAL1")
    this$SPECIAL2 <- PaymentTransactionKeys.jnew_1("SPECIAL2")
    this$SPECIAL3 <- PaymentTransactionKeys.jnew_1("SPECIAL3")
    this$PARTNER <- PaymentTransactionKeys.jnew_1("PARTNER")
    this$VENDOR <- PaymentTransactionKeys.jnew_1("VENDOR")
    this$USER <- PaymentTransactionKeys.jnew_1("USER")
    this$PWD <- PaymentTransactionKeys.jnew_1("PWD")
    this$CHKNUM <- PaymentTransactionKeys.jnew_1("CHKNUM")
    this$AVSADDR <- PaymentTransactionKeys.jnew_1("AVSADDR")
    this$AVSZIP <- PaymentTransactionKeys.jnew_1("AVSZIP")
    this$PNREF <- PaymentTransactionKeys.jnew_1("PNREF")
    this$RESPMSG <- PaymentTransactionKeys.jnew_1("RESPMSG")
    this$RESULT <- PaymentTransactionKeys.jnew_1("RESULT")
    this$ORIGRESULT <- PaymentTransactionKeys.jnew_1("ORIGRESULT")
    this$STATUS <- PaymentTransactionKeys.jnew_1("STATUS")
    this$FRAUDCODE <- PaymentTransactionKeys.jnew_1("FRAUDCODE")
    this$FRAUDMSG <- PaymentTransactionKeys.jnew_1("FRAUDMSG")
    this$ERRCODE <- PaymentTransactionKeys.jnew_1("ERRCODE")
    this$SCORE <- PaymentTransactionKeys.jnew_1("SCORE")
    this$REASON1 <- PaymentTransactionKeys.jnew_1("REASON1")
    this$REASON2 <- PaymentTransactionKeys.jnew_1("REASON2")
    this$REASON3 <- PaymentTransactionKeys.jnew_1("REASON3")
    this$EXCEPTION1 <- PaymentTransactionKeys.jnew_1("EXCEPTION1")
    this$EXCEPTION2 <- PaymentTransactionKeys.jnew_1("EXCEPTION2")
    this$EXCEPTION3 <- PaymentTransactionKeys.jnew_1("EXCEPTION3")
    this$EXCEPTION4 <- PaymentTransactionKeys.jnew_1("EXCEPTION4")
    this$EXCEPTION5 <- PaymentTransactionKeys.jnew_1("EXCEPTION5")
    this$EXCEPTION6 <- PaymentTransactionKeys.jnew_1("EXCEPTION6")
    this$EXCEPTION7 <- PaymentTransactionKeys.jnew_1("EXCEPTION7")
    invisible(NULL)
}
PaymentTransactionKeysFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    PaymentTransactionKeysFactory.jfields(this)
    invisible(this)
}
PaymentTransactionKeysFactory.jnew_0 <- function() { this <- JR.newObject(PaymentTransactionKeysFactory.jclass); PaymentTransactionKeysFactory.jinit_0(this); this }

PaymentTransactionKeysFactory.jm_getInstance_0 <- function() {
        return(PaymentTransactionKeysFactory.jstatic_instance())
}



