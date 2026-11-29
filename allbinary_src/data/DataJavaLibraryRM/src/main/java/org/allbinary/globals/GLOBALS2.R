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
# package org.allbinary.globals

GLOBALS2.jclass <- JR.newClass("GLOBALS2", function() JObject.jclass, function() list(),
    list(), FALSE)
GLOBALS2.jcell_GETCURRENTLOCATION <- NULL
GLOBALS2.jcell_GETCURRENTHOMELOCATION <- NULL
GLOBALS2.jcell_GENERATEALLSTORES <- NULL
GLOBALS2.jcell_LICENSEAGREEMENT <- NULL
GLOBALS2.jcell_CREATEDATABASES <- NULL
GLOBALS2.jcell_VIEWNAME <- NULL
GLOBALS2.jcell_SETSHIPPINGTYPE <- NULL
GLOBALS2.jcell_VIEWSUMMARY <- NULL
GLOBALS2.jcell_SET <- NULL
GLOBALS2.jcell_SELECT <- NULL
GLOBALS2.jcell_SELECTNEW <- NULL
GLOBALS2.jcell_SELECTEXISTING <- NULL
GLOBALS2.jcell_PROCESS <- NULL
GLOBALS2.jcell_LOGINSUCCESS <- NULL
GLOBALS2.jcell_LOGINFAILED <- NULL
GLOBALS2.jcell_NONE <- NULL
GLOBALS2.jcell_TOP <- NULL
GLOBALS2.jcell_LEFT <- NULL
GLOBALS2.jcell_RIGHT <- NULL
GLOBALS2.jcell_BACK <- NULL
GLOBALS2.jcell_BOTTOM <- NULL
GLOBALS2.jcell_FRONT <- NULL
GLOBALS2.jcell_AUTHORIZE <- NULL
GLOBALS2.jcell_AUTHORIZEANDEVALBODY <- NULL
GLOBALS2.jcell_AUTHORIZEANDEVALBODYONERROR <- NULL
GLOBALS2.jcell_AUTHORIZEORDEREVALBODYONERROR <- NULL
GLOBALS2.jcell_AUTHORIZEFORMEVALBODYONERROR <- NULL
GLOBALS2.jcell_AUTHORIZEORDERANDSKIPBODY <- NULL
GLOBALS2.jcell_AUTHORIZEORDERANDEVALBODY <- NULL
GLOBALS2.jcell_EDITPRICING <- NULL
GLOBALS2.jcell_UPDATEPRICING <- NULL
GLOBALS2.jcell_SETPAYMENTMETHOD <- NULL
GLOBALS2.jcell_BACKUP <- NULL
GLOBALS2.jcell_RESTORE <- NULL
GLOBALS2.jcell_SUMMARY <- NULL
GLOBALS2.jcell_DESCRIPTION <- NULL
GLOBALS2.jcell_IMG <- NULL
GLOBALS2.jcell_HREF <- NULL
GLOBALS2.jcell_KEYWORD <- NULL
GLOBALS2.jcell_TYPE <- NULL
GLOBALS2.jcell_DATA <- NULL
GLOBALS2.jcell_NUM <- NULL
GLOBALS2.jcell_PRICE <- NULL
GLOBALS2.jcell_REGISTER <- NULL
GLOBALS2.jcell_CHECKOUT <- NULL
GLOBALS2.jcell_ADMINCOMMAND <- NULL
GLOBALS2.jcell_PROCESSBODYIFNOTAUTHENTICATED <- NULL
GLOBALS2.jcell_PROCESSBODYIFAUTHENTICATED <- NULL
GLOBALS2.jcell_PROCESSTRANSACTION <- NULL
GLOBALS2.jcell_NEWPASSWORD <- NULL
GLOBALS2.jcell_CHANGEPASSWORD <- NULL
GLOBALS2.jcell_JDBCDRIVER <- NULL
GLOBALS2.jcell_WEBAPPPATH <- NULL
GLOBALS2.jcell_AMOUNTVALUE <- NULL
GLOBALS2.jcell_GETORDERIDFROMSESSION <- NULL
GLOBALS2.jcell_SETUPPAYMENTMETHODS <- NULL
GLOBALS2.jcell_CANCELSTOREFRONT <- NULL
GLOBALS2.jcell_ADJUST <- NULL
GLOBALS2.jcell_ISASUBSET <- NULL
GLOBALS2.jcell_NOTASUBSET <- NULL
GLOBALS2.jcell_GENERATE <- NULL
GLOBALS2.jcell_VIEW <- NULL
GLOBALS2.jcell_EDIT <- NULL
GLOBALS2.jcell_NEW <- NULL
GLOBALS2.jcell_SEARCH <- NULL
GLOBALS2.jclinitDone <- FALSE
GLOBALS2.jclinit <- function() {
    if (!GLOBALS2.jclinitDone) {
        GLOBALS2.jclinitDone <<- TRUE
        GLOBALS2.jcell_GETCURRENTLOCATION <<- "Get Current Location"
        GLOBALS2.jcell_GETCURRENTHOMELOCATION <<- "Get Current Home Location"
        GLOBALS2.jcell_GENERATEALLSTORES <<- "Generate All Stores"
        GLOBALS2.jcell_LICENSEAGREEMENT <<- "License Agreement"
        GLOBALS2.jcell_CREATEDATABASES <<- "Create Databases"
        GLOBALS2.jcell_VIEWNAME <<- "VIEW_NAME"
        GLOBALS2.jcell_SETSHIPPINGTYPE <<- "Set Shipping Type"
        GLOBALS2.jcell_VIEWSUMMARY <<- "View Summary"
        GLOBALS2.jcell_SET <<- "Set"
        GLOBALS2.jcell_SELECT <<- "Select"
        GLOBALS2.jcell_SELECTNEW <<- "Select New"
        GLOBALS2.jcell_SELECTEXISTING <<- "Select Existing"
        GLOBALS2.jcell_PROCESS <<- "Process"
        GLOBALS2.jcell_LOGINSUCCESS <<- "Login Successful"
        GLOBALS2.jcell_LOGINFAILED <<- "Login Failed"
        GLOBALS2.jcell_NONE <<- "None"
        GLOBALS2.jcell_TOP <<- "Top"
        GLOBALS2.jcell_LEFT <<- "Left"
        GLOBALS2.jcell_RIGHT <<- "Right"
        GLOBALS2.jcell_BACK <<- "Back"
        GLOBALS2.jcell_BOTTOM <<- "Bottom"
        GLOBALS2.jcell_FRONT <<- "Front"
        GLOBALS2.jcell_AUTHORIZE <<- "Authorize"
        GLOBALS2.jcell_AUTHORIZEANDEVALBODY <<- "Authorize AND EVAL BODY"
        GLOBALS2.jcell_AUTHORIZEANDEVALBODYONERROR <<- "Authorize AND EVAL BODY On Error"
        GLOBALS2.jcell_AUTHORIZEORDEREVALBODYONERROR <<- "Authorize Order Eval On Error"
        GLOBALS2.jcell_AUTHORIZEFORMEVALBODYONERROR <<- "Authorize Form Eval On Error"
        GLOBALS2.jcell_AUTHORIZEORDERANDSKIPBODY <<- "Authorize Order Skip"
        GLOBALS2.jcell_AUTHORIZEORDERANDEVALBODY <<- "Authorize Order Eval"
        GLOBALS2.jcell_EDITPRICING <<- "Edit Pricing"
        GLOBALS2.jcell_UPDATEPRICING <<- "Update Pricing"
        GLOBALS2.jcell_SETPAYMENTMETHOD <<- "Set Payment Method"
        GLOBALS2.jcell_BACKUP <<- "Backup"
        GLOBALS2.jcell_RESTORE <<- "Restore"
        GLOBALS2.jcell_SUMMARY <<- "Summary"
        GLOBALS2.jcell_DESCRIPTION <<- "Description"
        GLOBALS2.jcell_IMG <<- "img"
        GLOBALS2.jcell_HREF <<- "href"
        GLOBALS2.jcell_KEYWORD <<- "keyword"
        GLOBALS2.jcell_TYPE <<- "TYPE"
        GLOBALS2.jcell_DATA <<- "DATA"
        GLOBALS2.jcell_NUM <<- "NUM"
        GLOBALS2.jcell_PRICE <<- "PRICE"
        GLOBALS2.jcell_REGISTER <<- "Register"
        GLOBALS2.jcell_CHECKOUT <<- "Checkout"
        GLOBALS2.jcell_ADMINCOMMAND <<- "AdminCommand"
        GLOBALS2.jcell_PROCESSBODYIFNOTAUTHENTICATED <<- "Not Authenticated"
        GLOBALS2.jcell_PROCESSBODYIFAUTHENTICATED <<- "Authenticated"
        GLOBALS2.jcell_PROCESSTRANSACTION <<- "Process Transaction"
        GLOBALS2.jcell_NEWPASSWORD <<- "New Password"
        GLOBALS2.jcell_CHANGEPASSWORD <<- "Change Password"
        GLOBALS2.jcell_JDBCDRIVER <<- "Jdbc Driver"
        GLOBALS2.jcell_WEBAPPPATH <<- "Webapp Path"
        GLOBALS2.jcell_AMOUNTVALUE <<- "Amount Value"
        GLOBALS2.jcell_GETORDERIDFROMSESSION <<- "Get Order Id From Session"
        GLOBALS2.jcell_SETUPPAYMENTMETHODS <<- "Setup Payment Methods"
        GLOBALS2.jcell_CANCELSTOREFRONT <<- "Cancel Store Front"
        GLOBALS2.jcell_ADJUST <<- "Adjust"
        GLOBALS2.jcell_ISASUBSET <<- "Is a Subset"
        GLOBALS2.jcell_NOTASUBSET <<- "Not a Subset"
        GLOBALS2.jcell_GENERATE <<- "Generate"
        GLOBALS2.jcell_VIEW <<- "View"
        GLOBALS2.jcell_EDIT <<- "Edit"
        GLOBALS2.jcell_NEW <<- "New"
        GLOBALS2.jcell_SEARCH <<- "Search"
    }
    invisible(NULL)
}
GLOBALS2.jstatic_GETCURRENTLOCATION <- function() { GLOBALS2.jclinit(); GLOBALS2.jcell_GETCURRENTLOCATION }
GLOBALS2.jsetstatic_GETCURRENTLOCATION <- function(jvalue) { GLOBALS2.jclinit(); GLOBALS2.jcell_GETCURRENTLOCATION <<- jvalue; invisible(jvalue) }
GLOBALS2.jstatic_GETCURRENTHOMELOCATION <- function() { GLOBALS2.jclinit(); GLOBALS2.jcell_GETCURRENTHOMELOCATION }
GLOBALS2.jsetstatic_GETCURRENTHOMELOCATION <- function(jvalue) { GLOBALS2.jclinit(); GLOBALS2.jcell_GETCURRENTHOMELOCATION <<- jvalue; invisible(jvalue) }
GLOBALS2.jstatic_GENERATEALLSTORES <- function() { GLOBALS2.jclinit(); GLOBALS2.jcell_GENERATEALLSTORES }
GLOBALS2.jsetstatic_GENERATEALLSTORES <- function(jvalue) { GLOBALS2.jclinit(); GLOBALS2.jcell_GENERATEALLSTORES <<- jvalue; invisible(jvalue) }
GLOBALS2.jstatic_LICENSEAGREEMENT <- function() { GLOBALS2.jclinit(); GLOBALS2.jcell_LICENSEAGREEMENT }
GLOBALS2.jsetstatic_LICENSEAGREEMENT <- function(jvalue) { GLOBALS2.jclinit(); GLOBALS2.jcell_LICENSEAGREEMENT <<- jvalue; invisible(jvalue) }
GLOBALS2.jstatic_CREATEDATABASES <- function() { GLOBALS2.jclinit(); GLOBALS2.jcell_CREATEDATABASES }
GLOBALS2.jsetstatic_CREATEDATABASES <- function(jvalue) { GLOBALS2.jclinit(); GLOBALS2.jcell_CREATEDATABASES <<- jvalue; invisible(jvalue) }
GLOBALS2.jstatic_VIEWNAME <- function() { GLOBALS2.jclinit(); GLOBALS2.jcell_VIEWNAME }
GLOBALS2.jsetstatic_VIEWNAME <- function(jvalue) { GLOBALS2.jclinit(); GLOBALS2.jcell_VIEWNAME <<- jvalue; invisible(jvalue) }
GLOBALS2.jstatic_SETSHIPPINGTYPE <- function() { GLOBALS2.jclinit(); GLOBALS2.jcell_SETSHIPPINGTYPE }
GLOBALS2.jsetstatic_SETSHIPPINGTYPE <- function(jvalue) { GLOBALS2.jclinit(); GLOBALS2.jcell_SETSHIPPINGTYPE <<- jvalue; invisible(jvalue) }
GLOBALS2.jstatic_VIEWSUMMARY <- function() { GLOBALS2.jclinit(); GLOBALS2.jcell_VIEWSUMMARY }
GLOBALS2.jsetstatic_VIEWSUMMARY <- function(jvalue) { GLOBALS2.jclinit(); GLOBALS2.jcell_VIEWSUMMARY <<- jvalue; invisible(jvalue) }
GLOBALS2.jstatic_SET <- function() { GLOBALS2.jclinit(); GLOBALS2.jcell_SET }
GLOBALS2.jsetstatic_SET <- function(jvalue) { GLOBALS2.jclinit(); GLOBALS2.jcell_SET <<- jvalue; invisible(jvalue) }
GLOBALS2.jstatic_SELECT <- function() { GLOBALS2.jclinit(); GLOBALS2.jcell_SELECT }
GLOBALS2.jsetstatic_SELECT <- function(jvalue) { GLOBALS2.jclinit(); GLOBALS2.jcell_SELECT <<- jvalue; invisible(jvalue) }
GLOBALS2.jstatic_SELECTNEW <- function() { GLOBALS2.jclinit(); GLOBALS2.jcell_SELECTNEW }
GLOBALS2.jsetstatic_SELECTNEW <- function(jvalue) { GLOBALS2.jclinit(); GLOBALS2.jcell_SELECTNEW <<- jvalue; invisible(jvalue) }
GLOBALS2.jstatic_SELECTEXISTING <- function() { GLOBALS2.jclinit(); GLOBALS2.jcell_SELECTEXISTING }
GLOBALS2.jsetstatic_SELECTEXISTING <- function(jvalue) { GLOBALS2.jclinit(); GLOBALS2.jcell_SELECTEXISTING <<- jvalue; invisible(jvalue) }
GLOBALS2.jstatic_PROCESS <- function() { GLOBALS2.jclinit(); GLOBALS2.jcell_PROCESS }
GLOBALS2.jsetstatic_PROCESS <- function(jvalue) { GLOBALS2.jclinit(); GLOBALS2.jcell_PROCESS <<- jvalue; invisible(jvalue) }
GLOBALS2.jstatic_LOGINSUCCESS <- function() { GLOBALS2.jclinit(); GLOBALS2.jcell_LOGINSUCCESS }
GLOBALS2.jsetstatic_LOGINSUCCESS <- function(jvalue) { GLOBALS2.jclinit(); GLOBALS2.jcell_LOGINSUCCESS <<- jvalue; invisible(jvalue) }
GLOBALS2.jstatic_LOGINFAILED <- function() { GLOBALS2.jclinit(); GLOBALS2.jcell_LOGINFAILED }
GLOBALS2.jsetstatic_LOGINFAILED <- function(jvalue) { GLOBALS2.jclinit(); GLOBALS2.jcell_LOGINFAILED <<- jvalue; invisible(jvalue) }
GLOBALS2.jstatic_NONE <- function() { GLOBALS2.jclinit(); GLOBALS2.jcell_NONE }
GLOBALS2.jsetstatic_NONE <- function(jvalue) { GLOBALS2.jclinit(); GLOBALS2.jcell_NONE <<- jvalue; invisible(jvalue) }
GLOBALS2.jstatic_TOP <- function() { GLOBALS2.jclinit(); GLOBALS2.jcell_TOP }
GLOBALS2.jsetstatic_TOP <- function(jvalue) { GLOBALS2.jclinit(); GLOBALS2.jcell_TOP <<- jvalue; invisible(jvalue) }
GLOBALS2.jstatic_LEFT <- function() { GLOBALS2.jclinit(); GLOBALS2.jcell_LEFT }
GLOBALS2.jsetstatic_LEFT <- function(jvalue) { GLOBALS2.jclinit(); GLOBALS2.jcell_LEFT <<- jvalue; invisible(jvalue) }
GLOBALS2.jstatic_RIGHT <- function() { GLOBALS2.jclinit(); GLOBALS2.jcell_RIGHT }
GLOBALS2.jsetstatic_RIGHT <- function(jvalue) { GLOBALS2.jclinit(); GLOBALS2.jcell_RIGHT <<- jvalue; invisible(jvalue) }
GLOBALS2.jstatic_BACK <- function() { GLOBALS2.jclinit(); GLOBALS2.jcell_BACK }
GLOBALS2.jsetstatic_BACK <- function(jvalue) { GLOBALS2.jclinit(); GLOBALS2.jcell_BACK <<- jvalue; invisible(jvalue) }
GLOBALS2.jstatic_BOTTOM <- function() { GLOBALS2.jclinit(); GLOBALS2.jcell_BOTTOM }
GLOBALS2.jsetstatic_BOTTOM <- function(jvalue) { GLOBALS2.jclinit(); GLOBALS2.jcell_BOTTOM <<- jvalue; invisible(jvalue) }
GLOBALS2.jstatic_FRONT <- function() { GLOBALS2.jclinit(); GLOBALS2.jcell_FRONT }
GLOBALS2.jsetstatic_FRONT <- function(jvalue) { GLOBALS2.jclinit(); GLOBALS2.jcell_FRONT <<- jvalue; invisible(jvalue) }
GLOBALS2.jstatic_AUTHORIZE <- function() { GLOBALS2.jclinit(); GLOBALS2.jcell_AUTHORIZE }
GLOBALS2.jsetstatic_AUTHORIZE <- function(jvalue) { GLOBALS2.jclinit(); GLOBALS2.jcell_AUTHORIZE <<- jvalue; invisible(jvalue) }
GLOBALS2.jstatic_AUTHORIZEANDEVALBODY <- function() { GLOBALS2.jclinit(); GLOBALS2.jcell_AUTHORIZEANDEVALBODY }
GLOBALS2.jsetstatic_AUTHORIZEANDEVALBODY <- function(jvalue) { GLOBALS2.jclinit(); GLOBALS2.jcell_AUTHORIZEANDEVALBODY <<- jvalue; invisible(jvalue) }
GLOBALS2.jstatic_AUTHORIZEANDEVALBODYONERROR <- function() { GLOBALS2.jclinit(); GLOBALS2.jcell_AUTHORIZEANDEVALBODYONERROR }
GLOBALS2.jsetstatic_AUTHORIZEANDEVALBODYONERROR <- function(jvalue) { GLOBALS2.jclinit(); GLOBALS2.jcell_AUTHORIZEANDEVALBODYONERROR <<- jvalue; invisible(jvalue) }
GLOBALS2.jstatic_AUTHORIZEORDEREVALBODYONERROR <- function() { GLOBALS2.jclinit(); GLOBALS2.jcell_AUTHORIZEORDEREVALBODYONERROR }
GLOBALS2.jsetstatic_AUTHORIZEORDEREVALBODYONERROR <- function(jvalue) { GLOBALS2.jclinit(); GLOBALS2.jcell_AUTHORIZEORDEREVALBODYONERROR <<- jvalue; invisible(jvalue) }
GLOBALS2.jstatic_AUTHORIZEFORMEVALBODYONERROR <- function() { GLOBALS2.jclinit(); GLOBALS2.jcell_AUTHORIZEFORMEVALBODYONERROR }
GLOBALS2.jsetstatic_AUTHORIZEFORMEVALBODYONERROR <- function(jvalue) { GLOBALS2.jclinit(); GLOBALS2.jcell_AUTHORIZEFORMEVALBODYONERROR <<- jvalue; invisible(jvalue) }
GLOBALS2.jstatic_AUTHORIZEORDERANDSKIPBODY <- function() { GLOBALS2.jclinit(); GLOBALS2.jcell_AUTHORIZEORDERANDSKIPBODY }
GLOBALS2.jsetstatic_AUTHORIZEORDERANDSKIPBODY <- function(jvalue) { GLOBALS2.jclinit(); GLOBALS2.jcell_AUTHORIZEORDERANDSKIPBODY <<- jvalue; invisible(jvalue) }
GLOBALS2.jstatic_AUTHORIZEORDERANDEVALBODY <- function() { GLOBALS2.jclinit(); GLOBALS2.jcell_AUTHORIZEORDERANDEVALBODY }
GLOBALS2.jsetstatic_AUTHORIZEORDERANDEVALBODY <- function(jvalue) { GLOBALS2.jclinit(); GLOBALS2.jcell_AUTHORIZEORDERANDEVALBODY <<- jvalue; invisible(jvalue) }
GLOBALS2.jstatic_EDITPRICING <- function() { GLOBALS2.jclinit(); GLOBALS2.jcell_EDITPRICING }
GLOBALS2.jsetstatic_EDITPRICING <- function(jvalue) { GLOBALS2.jclinit(); GLOBALS2.jcell_EDITPRICING <<- jvalue; invisible(jvalue) }
GLOBALS2.jstatic_UPDATEPRICING <- function() { GLOBALS2.jclinit(); GLOBALS2.jcell_UPDATEPRICING }
GLOBALS2.jsetstatic_UPDATEPRICING <- function(jvalue) { GLOBALS2.jclinit(); GLOBALS2.jcell_UPDATEPRICING <<- jvalue; invisible(jvalue) }
GLOBALS2.jstatic_SETPAYMENTMETHOD <- function() { GLOBALS2.jclinit(); GLOBALS2.jcell_SETPAYMENTMETHOD }
GLOBALS2.jsetstatic_SETPAYMENTMETHOD <- function(jvalue) { GLOBALS2.jclinit(); GLOBALS2.jcell_SETPAYMENTMETHOD <<- jvalue; invisible(jvalue) }
GLOBALS2.jstatic_BACKUP <- function() { GLOBALS2.jclinit(); GLOBALS2.jcell_BACKUP }
GLOBALS2.jsetstatic_BACKUP <- function(jvalue) { GLOBALS2.jclinit(); GLOBALS2.jcell_BACKUP <<- jvalue; invisible(jvalue) }
GLOBALS2.jstatic_RESTORE <- function() { GLOBALS2.jclinit(); GLOBALS2.jcell_RESTORE }
GLOBALS2.jsetstatic_RESTORE <- function(jvalue) { GLOBALS2.jclinit(); GLOBALS2.jcell_RESTORE <<- jvalue; invisible(jvalue) }
GLOBALS2.jstatic_SUMMARY <- function() { GLOBALS2.jclinit(); GLOBALS2.jcell_SUMMARY }
GLOBALS2.jsetstatic_SUMMARY <- function(jvalue) { GLOBALS2.jclinit(); GLOBALS2.jcell_SUMMARY <<- jvalue; invisible(jvalue) }
GLOBALS2.jstatic_DESCRIPTION <- function() { GLOBALS2.jclinit(); GLOBALS2.jcell_DESCRIPTION }
GLOBALS2.jsetstatic_DESCRIPTION <- function(jvalue) { GLOBALS2.jclinit(); GLOBALS2.jcell_DESCRIPTION <<- jvalue; invisible(jvalue) }
GLOBALS2.jstatic_IMG <- function() { GLOBALS2.jclinit(); GLOBALS2.jcell_IMG }
GLOBALS2.jsetstatic_IMG <- function(jvalue) { GLOBALS2.jclinit(); GLOBALS2.jcell_IMG <<- jvalue; invisible(jvalue) }
GLOBALS2.jstatic_HREF <- function() { GLOBALS2.jclinit(); GLOBALS2.jcell_HREF }
GLOBALS2.jsetstatic_HREF <- function(jvalue) { GLOBALS2.jclinit(); GLOBALS2.jcell_HREF <<- jvalue; invisible(jvalue) }
GLOBALS2.jstatic_KEYWORD <- function() { GLOBALS2.jclinit(); GLOBALS2.jcell_KEYWORD }
GLOBALS2.jsetstatic_KEYWORD <- function(jvalue) { GLOBALS2.jclinit(); GLOBALS2.jcell_KEYWORD <<- jvalue; invisible(jvalue) }
GLOBALS2.jstatic_TYPE <- function() { GLOBALS2.jclinit(); GLOBALS2.jcell_TYPE }
GLOBALS2.jsetstatic_TYPE <- function(jvalue) { GLOBALS2.jclinit(); GLOBALS2.jcell_TYPE <<- jvalue; invisible(jvalue) }
GLOBALS2.jstatic_DATA <- function() { GLOBALS2.jclinit(); GLOBALS2.jcell_DATA }
GLOBALS2.jsetstatic_DATA <- function(jvalue) { GLOBALS2.jclinit(); GLOBALS2.jcell_DATA <<- jvalue; invisible(jvalue) }
GLOBALS2.jstatic_NUM <- function() { GLOBALS2.jclinit(); GLOBALS2.jcell_NUM }
GLOBALS2.jsetstatic_NUM <- function(jvalue) { GLOBALS2.jclinit(); GLOBALS2.jcell_NUM <<- jvalue; invisible(jvalue) }
GLOBALS2.jstatic_PRICE <- function() { GLOBALS2.jclinit(); GLOBALS2.jcell_PRICE }
GLOBALS2.jsetstatic_PRICE <- function(jvalue) { GLOBALS2.jclinit(); GLOBALS2.jcell_PRICE <<- jvalue; invisible(jvalue) }
GLOBALS2.jstatic_REGISTER <- function() { GLOBALS2.jclinit(); GLOBALS2.jcell_REGISTER }
GLOBALS2.jsetstatic_REGISTER <- function(jvalue) { GLOBALS2.jclinit(); GLOBALS2.jcell_REGISTER <<- jvalue; invisible(jvalue) }
GLOBALS2.jstatic_CHECKOUT <- function() { GLOBALS2.jclinit(); GLOBALS2.jcell_CHECKOUT }
GLOBALS2.jsetstatic_CHECKOUT <- function(jvalue) { GLOBALS2.jclinit(); GLOBALS2.jcell_CHECKOUT <<- jvalue; invisible(jvalue) }
GLOBALS2.jstatic_ADMINCOMMAND <- function() { GLOBALS2.jclinit(); GLOBALS2.jcell_ADMINCOMMAND }
GLOBALS2.jsetstatic_ADMINCOMMAND <- function(jvalue) { GLOBALS2.jclinit(); GLOBALS2.jcell_ADMINCOMMAND <<- jvalue; invisible(jvalue) }
GLOBALS2.jstatic_PROCESSBODYIFNOTAUTHENTICATED <- function() { GLOBALS2.jclinit(); GLOBALS2.jcell_PROCESSBODYIFNOTAUTHENTICATED }
GLOBALS2.jsetstatic_PROCESSBODYIFNOTAUTHENTICATED <- function(jvalue) { GLOBALS2.jclinit(); GLOBALS2.jcell_PROCESSBODYIFNOTAUTHENTICATED <<- jvalue; invisible(jvalue) }
GLOBALS2.jstatic_PROCESSBODYIFAUTHENTICATED <- function() { GLOBALS2.jclinit(); GLOBALS2.jcell_PROCESSBODYIFAUTHENTICATED }
GLOBALS2.jsetstatic_PROCESSBODYIFAUTHENTICATED <- function(jvalue) { GLOBALS2.jclinit(); GLOBALS2.jcell_PROCESSBODYIFAUTHENTICATED <<- jvalue; invisible(jvalue) }
GLOBALS2.jstatic_PROCESSTRANSACTION <- function() { GLOBALS2.jclinit(); GLOBALS2.jcell_PROCESSTRANSACTION }
GLOBALS2.jsetstatic_PROCESSTRANSACTION <- function(jvalue) { GLOBALS2.jclinit(); GLOBALS2.jcell_PROCESSTRANSACTION <<- jvalue; invisible(jvalue) }
GLOBALS2.jstatic_NEWPASSWORD <- function() { GLOBALS2.jclinit(); GLOBALS2.jcell_NEWPASSWORD }
GLOBALS2.jsetstatic_NEWPASSWORD <- function(jvalue) { GLOBALS2.jclinit(); GLOBALS2.jcell_NEWPASSWORD <<- jvalue; invisible(jvalue) }
GLOBALS2.jstatic_CHANGEPASSWORD <- function() { GLOBALS2.jclinit(); GLOBALS2.jcell_CHANGEPASSWORD }
GLOBALS2.jsetstatic_CHANGEPASSWORD <- function(jvalue) { GLOBALS2.jclinit(); GLOBALS2.jcell_CHANGEPASSWORD <<- jvalue; invisible(jvalue) }
GLOBALS2.jstatic_JDBCDRIVER <- function() { GLOBALS2.jclinit(); GLOBALS2.jcell_JDBCDRIVER }
GLOBALS2.jsetstatic_JDBCDRIVER <- function(jvalue) { GLOBALS2.jclinit(); GLOBALS2.jcell_JDBCDRIVER <<- jvalue; invisible(jvalue) }
GLOBALS2.jstatic_WEBAPPPATH <- function() { GLOBALS2.jclinit(); GLOBALS2.jcell_WEBAPPPATH }
GLOBALS2.jsetstatic_WEBAPPPATH <- function(jvalue) { GLOBALS2.jclinit(); GLOBALS2.jcell_WEBAPPPATH <<- jvalue; invisible(jvalue) }
GLOBALS2.jstatic_AMOUNTVALUE <- function() { GLOBALS2.jclinit(); GLOBALS2.jcell_AMOUNTVALUE }
GLOBALS2.jsetstatic_AMOUNTVALUE <- function(jvalue) { GLOBALS2.jclinit(); GLOBALS2.jcell_AMOUNTVALUE <<- jvalue; invisible(jvalue) }
GLOBALS2.jstatic_GETORDERIDFROMSESSION <- function() { GLOBALS2.jclinit(); GLOBALS2.jcell_GETORDERIDFROMSESSION }
GLOBALS2.jsetstatic_GETORDERIDFROMSESSION <- function(jvalue) { GLOBALS2.jclinit(); GLOBALS2.jcell_GETORDERIDFROMSESSION <<- jvalue; invisible(jvalue) }
GLOBALS2.jstatic_SETUPPAYMENTMETHODS <- function() { GLOBALS2.jclinit(); GLOBALS2.jcell_SETUPPAYMENTMETHODS }
GLOBALS2.jsetstatic_SETUPPAYMENTMETHODS <- function(jvalue) { GLOBALS2.jclinit(); GLOBALS2.jcell_SETUPPAYMENTMETHODS <<- jvalue; invisible(jvalue) }
GLOBALS2.jstatic_CANCELSTOREFRONT <- function() { GLOBALS2.jclinit(); GLOBALS2.jcell_CANCELSTOREFRONT }
GLOBALS2.jsetstatic_CANCELSTOREFRONT <- function(jvalue) { GLOBALS2.jclinit(); GLOBALS2.jcell_CANCELSTOREFRONT <<- jvalue; invisible(jvalue) }
GLOBALS2.jstatic_ADJUST <- function() { GLOBALS2.jclinit(); GLOBALS2.jcell_ADJUST }
GLOBALS2.jsetstatic_ADJUST <- function(jvalue) { GLOBALS2.jclinit(); GLOBALS2.jcell_ADJUST <<- jvalue; invisible(jvalue) }
GLOBALS2.jstatic_ISASUBSET <- function() { GLOBALS2.jclinit(); GLOBALS2.jcell_ISASUBSET }
GLOBALS2.jsetstatic_ISASUBSET <- function(jvalue) { GLOBALS2.jclinit(); GLOBALS2.jcell_ISASUBSET <<- jvalue; invisible(jvalue) }
GLOBALS2.jstatic_NOTASUBSET <- function() { GLOBALS2.jclinit(); GLOBALS2.jcell_NOTASUBSET }
GLOBALS2.jsetstatic_NOTASUBSET <- function(jvalue) { GLOBALS2.jclinit(); GLOBALS2.jcell_NOTASUBSET <<- jvalue; invisible(jvalue) }
GLOBALS2.jstatic_GENERATE <- function() { GLOBALS2.jclinit(); GLOBALS2.jcell_GENERATE }
GLOBALS2.jsetstatic_GENERATE <- function(jvalue) { GLOBALS2.jclinit(); GLOBALS2.jcell_GENERATE <<- jvalue; invisible(jvalue) }
GLOBALS2.jstatic_VIEW <- function() { GLOBALS2.jclinit(); GLOBALS2.jcell_VIEW }
GLOBALS2.jsetstatic_VIEW <- function(jvalue) { GLOBALS2.jclinit(); GLOBALS2.jcell_VIEW <<- jvalue; invisible(jvalue) }
GLOBALS2.jstatic_EDIT <- function() { GLOBALS2.jclinit(); GLOBALS2.jcell_EDIT }
GLOBALS2.jsetstatic_EDIT <- function(jvalue) { GLOBALS2.jclinit(); GLOBALS2.jcell_EDIT <<- jvalue; invisible(jvalue) }
GLOBALS2.jstatic_NEW <- function() { GLOBALS2.jclinit(); GLOBALS2.jcell_NEW }
GLOBALS2.jsetstatic_NEW <- function(jvalue) { GLOBALS2.jclinit(); GLOBALS2.jcell_NEW <<- jvalue; invisible(jvalue) }
GLOBALS2.jstatic_SEARCH <- function() { GLOBALS2.jclinit(); GLOBALS2.jcell_SEARCH }
GLOBALS2.jsetstatic_SEARCH <- function(jvalue) { GLOBALS2.jclinit(); GLOBALS2.jcell_SEARCH <<- jvalue; invisible(jvalue) }

GLOBALS2.jfields <- function(this) {
    invisible(NULL)
}
GLOBALS2.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    GLOBALS2.jfields(this)
    invisible(this)
}
GLOBALS2.jnew_0 <- function() { this <- JR.newObject(GLOBALS2.jclass); GLOBALS2.jinit_0(this); this }



