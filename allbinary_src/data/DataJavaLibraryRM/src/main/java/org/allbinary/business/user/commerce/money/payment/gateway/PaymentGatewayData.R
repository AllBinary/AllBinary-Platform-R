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
# package org.allbinary.business.user.commerce.money.payment.gateway

PaymentGatewayData.jclass <- JR.newClass("PaymentGatewayData", function() JObject.jclass, function() list(),
    list(key = NULL), FALSE)
PaymentGatewayData.jcell_CRYPTNUM <- 0
PaymentGatewayData.jcell_ID <- NULL
PaymentGatewayData.jcell_NAME <- NULL
PaymentGatewayData.jcell_VALUE <- NULL
PaymentGatewayData.jcell_PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE <- NULL
PaymentGatewayData.jcell_PAYMENTPROCESSORINTERFACEFACTORYINTERFACE <- NULL
PaymentGatewayData.jcell_MODE <- NULL
PaymentGatewayData.jcell_SERVERPROTOCOL <- NULL
PaymentGatewayData.jcell_SERVER <- NULL
PaymentGatewayData.jcell_SERVERPORT <- NULL
PaymentGatewayData.jcell_SERVERPATH <- NULL
PaymentGatewayData.jcell_TESTPROTOCOL <- NULL
PaymentGatewayData.jcell_TESTSERVER <- NULL
PaymentGatewayData.jcell_TESTPORT <- NULL
PaymentGatewayData.jcell_TESTPATH <- NULL
PaymentGatewayData.jcell_TIMEOUT <- NULL
PaymentGatewayData.jcell_PROXYPROTOCOL <- NULL
PaymentGatewayData.jcell_PROXYSERVER <- NULL
PaymentGatewayData.jcell_PROXYPATH <- NULL
PaymentGatewayData.jcell_PROXYUSERNAME <- NULL
PaymentGatewayData.jcell_PROXYPASSWORD <- NULL
PaymentGatewayData.jcell_PROXYPORT <- NULL
PaymentGatewayData.jcell_PROXYTIMEOUT <- NULL
PaymentGatewayData.jcell_SPECIAL1 <- NULL
PaymentGatewayData.jcell_SPECIAL2 <- NULL
PaymentGatewayData.jcell_SPECIAL3 <- NULL
PaymentGatewayData.jcell_SPECIAL4 <- NULL
PaymentGatewayData.jcell_SPECIAL5 <- NULL
PaymentGatewayData.jcell_SPECIAL6 <- NULL
PaymentGatewayData.jcell_SPECIAL7 <- NULL
PaymentGatewayData.jcell_SPECIAL8 <- NULL
PaymentGatewayData.jcell_SPECIAL9 <- NULL
PaymentGatewayData.jclinitDone <- FALSE
PaymentGatewayData.jclinit <- function() {
    if (!PaymentGatewayData.jclinitDone) {
        PaymentGatewayData.jclinitDone <<- TRUE
        PaymentGatewayData.jcell_CRYPTNUM <<- 5
        PaymentGatewayData.jcell_ID <<- PaymentGatewayData.jnew_1("PAYMENTGATEWAY_ID")
        PaymentGatewayData.jcell_NAME <<- PaymentGatewayData.jnew_1("PAYMENTGATEWAY_NAME")
        PaymentGatewayData.jcell_VALUE <<- PaymentGatewayData.jnew_1("PAYMENTGATEWAY_VALUE")
        PaymentGatewayData.jcell_PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE <<- PaymentGatewayData.jnew_1("PAYMENTGATEWAY_PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE")
        PaymentGatewayData.jcell_PAYMENTPROCESSORINTERFACEFACTORYINTERFACE <<- PaymentGatewayData.jnew_1("PAYMENTGATEWAY_PAYMENTPROCESSORINTERFACEFACTORYINTERFACE")
        PaymentGatewayData.jcell_MODE <<- PaymentGatewayData.jnew_1("MODE")
        PaymentGatewayData.jcell_SERVERPROTOCOL <<- PaymentGatewayData.jnew_1("SERVERPROTOCOL")
        PaymentGatewayData.jcell_SERVER <<- PaymentGatewayData.jnew_1("SERVER")
        PaymentGatewayData.jcell_SERVERPORT <<- PaymentGatewayData.jnew_1("SERVERPORT")
        PaymentGatewayData.jcell_SERVERPATH <<- PaymentGatewayData.jnew_1("SERVERPATH")
        PaymentGatewayData.jcell_TESTPROTOCOL <<- PaymentGatewayData.jnew_1("TESTSERVERPROTOCOL")
        PaymentGatewayData.jcell_TESTSERVER <<- PaymentGatewayData.jnew_1("TESTSERVER")
        PaymentGatewayData.jcell_TESTPORT <<- PaymentGatewayData.jnew_1("TESTPORT")
        PaymentGatewayData.jcell_TESTPATH <<- PaymentGatewayData.jnew_1("TESTSERVERPATH")
        PaymentGatewayData.jcell_TIMEOUT <<- PaymentGatewayData.jnew_1("TIMEOUT")
        PaymentGatewayData.jcell_PROXYPROTOCOL <<- PaymentGatewayData.jnew_1("PROXYPROTOCOL")
        PaymentGatewayData.jcell_PROXYSERVER <<- PaymentGatewayData.jnew_1("PROXYSERVER")
        PaymentGatewayData.jcell_PROXYPATH <<- PaymentGatewayData.jnew_1("PROXYPATH")
        PaymentGatewayData.jcell_PROXYUSERNAME <<- PaymentGatewayData.jnew_1("PROXYUSERNAME")
        PaymentGatewayData.jcell_PROXYPASSWORD <<- PaymentGatewayData.jnew_1("PROXYPASSWORD")
        PaymentGatewayData.jcell_PROXYPORT <<- PaymentGatewayData.jnew_1("PROXYPORT")
        PaymentGatewayData.jcell_PROXYTIMEOUT <<- PaymentGatewayData.jnew_1("PROXYTIMEOUT")
        PaymentGatewayData.jcell_SPECIAL1 <<- PaymentGatewayData.jnew_1("SPECIAL1")
        PaymentGatewayData.jcell_SPECIAL2 <<- PaymentGatewayData.jnew_1("SPECIAL2")
        PaymentGatewayData.jcell_SPECIAL3 <<- PaymentGatewayData.jnew_1("SPECIAL3")
        PaymentGatewayData.jcell_SPECIAL4 <<- PaymentGatewayData.jnew_1("SPECIAL4")
        PaymentGatewayData.jcell_SPECIAL5 <<- PaymentGatewayData.jnew_1("SPECIAL5")
        PaymentGatewayData.jcell_SPECIAL6 <<- PaymentGatewayData.jnew_1("SPECIAL6")
        PaymentGatewayData.jcell_SPECIAL7 <<- PaymentGatewayData.jnew_1("SPECIAL7")
        PaymentGatewayData.jcell_SPECIAL8 <<- PaymentGatewayData.jnew_1("SPECIAL8")
        PaymentGatewayData.jcell_SPECIAL9 <<- PaymentGatewayData.jnew_1("SPECIAL9")
    }
    invisible(NULL)
}
PaymentGatewayData.jstatic_CRYPTNUM <- function() { PaymentGatewayData.jclinit(); PaymentGatewayData.jcell_CRYPTNUM }
PaymentGatewayData.jsetstatic_CRYPTNUM <- function(jvalue) { PaymentGatewayData.jclinit(); PaymentGatewayData.jcell_CRYPTNUM <<- jvalue; invisible(jvalue) }
PaymentGatewayData.jstatic_ID <- function() { PaymentGatewayData.jclinit(); PaymentGatewayData.jcell_ID }
PaymentGatewayData.jsetstatic_ID <- function(jvalue) { PaymentGatewayData.jclinit(); PaymentGatewayData.jcell_ID <<- jvalue; invisible(jvalue) }
PaymentGatewayData.jstatic_NAME <- function() { PaymentGatewayData.jclinit(); PaymentGatewayData.jcell_NAME }
PaymentGatewayData.jsetstatic_NAME <- function(jvalue) { PaymentGatewayData.jclinit(); PaymentGatewayData.jcell_NAME <<- jvalue; invisible(jvalue) }
PaymentGatewayData.jstatic_VALUE <- function() { PaymentGatewayData.jclinit(); PaymentGatewayData.jcell_VALUE }
PaymentGatewayData.jsetstatic_VALUE <- function(jvalue) { PaymentGatewayData.jclinit(); PaymentGatewayData.jcell_VALUE <<- jvalue; invisible(jvalue) }
PaymentGatewayData.jstatic_PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE <- function() { PaymentGatewayData.jclinit(); PaymentGatewayData.jcell_PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE }
PaymentGatewayData.jsetstatic_PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE <- function(jvalue) { PaymentGatewayData.jclinit(); PaymentGatewayData.jcell_PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE <<- jvalue; invisible(jvalue) }
PaymentGatewayData.jstatic_PAYMENTPROCESSORINTERFACEFACTORYINTERFACE <- function() { PaymentGatewayData.jclinit(); PaymentGatewayData.jcell_PAYMENTPROCESSORINTERFACEFACTORYINTERFACE }
PaymentGatewayData.jsetstatic_PAYMENTPROCESSORINTERFACEFACTORYINTERFACE <- function(jvalue) { PaymentGatewayData.jclinit(); PaymentGatewayData.jcell_PAYMENTPROCESSORINTERFACEFACTORYINTERFACE <<- jvalue; invisible(jvalue) }
PaymentGatewayData.jstatic_MODE <- function() { PaymentGatewayData.jclinit(); PaymentGatewayData.jcell_MODE }
PaymentGatewayData.jsetstatic_MODE <- function(jvalue) { PaymentGatewayData.jclinit(); PaymentGatewayData.jcell_MODE <<- jvalue; invisible(jvalue) }
PaymentGatewayData.jstatic_SERVERPROTOCOL <- function() { PaymentGatewayData.jclinit(); PaymentGatewayData.jcell_SERVERPROTOCOL }
PaymentGatewayData.jsetstatic_SERVERPROTOCOL <- function(jvalue) { PaymentGatewayData.jclinit(); PaymentGatewayData.jcell_SERVERPROTOCOL <<- jvalue; invisible(jvalue) }
PaymentGatewayData.jstatic_SERVER <- function() { PaymentGatewayData.jclinit(); PaymentGatewayData.jcell_SERVER }
PaymentGatewayData.jsetstatic_SERVER <- function(jvalue) { PaymentGatewayData.jclinit(); PaymentGatewayData.jcell_SERVER <<- jvalue; invisible(jvalue) }
PaymentGatewayData.jstatic_SERVERPORT <- function() { PaymentGatewayData.jclinit(); PaymentGatewayData.jcell_SERVERPORT }
PaymentGatewayData.jsetstatic_SERVERPORT <- function(jvalue) { PaymentGatewayData.jclinit(); PaymentGatewayData.jcell_SERVERPORT <<- jvalue; invisible(jvalue) }
PaymentGatewayData.jstatic_SERVERPATH <- function() { PaymentGatewayData.jclinit(); PaymentGatewayData.jcell_SERVERPATH }
PaymentGatewayData.jsetstatic_SERVERPATH <- function(jvalue) { PaymentGatewayData.jclinit(); PaymentGatewayData.jcell_SERVERPATH <<- jvalue; invisible(jvalue) }
PaymentGatewayData.jstatic_TESTPROTOCOL <- function() { PaymentGatewayData.jclinit(); PaymentGatewayData.jcell_TESTPROTOCOL }
PaymentGatewayData.jsetstatic_TESTPROTOCOL <- function(jvalue) { PaymentGatewayData.jclinit(); PaymentGatewayData.jcell_TESTPROTOCOL <<- jvalue; invisible(jvalue) }
PaymentGatewayData.jstatic_TESTSERVER <- function() { PaymentGatewayData.jclinit(); PaymentGatewayData.jcell_TESTSERVER }
PaymentGatewayData.jsetstatic_TESTSERVER <- function(jvalue) { PaymentGatewayData.jclinit(); PaymentGatewayData.jcell_TESTSERVER <<- jvalue; invisible(jvalue) }
PaymentGatewayData.jstatic_TESTPORT <- function() { PaymentGatewayData.jclinit(); PaymentGatewayData.jcell_TESTPORT }
PaymentGatewayData.jsetstatic_TESTPORT <- function(jvalue) { PaymentGatewayData.jclinit(); PaymentGatewayData.jcell_TESTPORT <<- jvalue; invisible(jvalue) }
PaymentGatewayData.jstatic_TESTPATH <- function() { PaymentGatewayData.jclinit(); PaymentGatewayData.jcell_TESTPATH }
PaymentGatewayData.jsetstatic_TESTPATH <- function(jvalue) { PaymentGatewayData.jclinit(); PaymentGatewayData.jcell_TESTPATH <<- jvalue; invisible(jvalue) }
PaymentGatewayData.jstatic_TIMEOUT <- function() { PaymentGatewayData.jclinit(); PaymentGatewayData.jcell_TIMEOUT }
PaymentGatewayData.jsetstatic_TIMEOUT <- function(jvalue) { PaymentGatewayData.jclinit(); PaymentGatewayData.jcell_TIMEOUT <<- jvalue; invisible(jvalue) }
PaymentGatewayData.jstatic_PROXYPROTOCOL <- function() { PaymentGatewayData.jclinit(); PaymentGatewayData.jcell_PROXYPROTOCOL }
PaymentGatewayData.jsetstatic_PROXYPROTOCOL <- function(jvalue) { PaymentGatewayData.jclinit(); PaymentGatewayData.jcell_PROXYPROTOCOL <<- jvalue; invisible(jvalue) }
PaymentGatewayData.jstatic_PROXYSERVER <- function() { PaymentGatewayData.jclinit(); PaymentGatewayData.jcell_PROXYSERVER }
PaymentGatewayData.jsetstatic_PROXYSERVER <- function(jvalue) { PaymentGatewayData.jclinit(); PaymentGatewayData.jcell_PROXYSERVER <<- jvalue; invisible(jvalue) }
PaymentGatewayData.jstatic_PROXYPATH <- function() { PaymentGatewayData.jclinit(); PaymentGatewayData.jcell_PROXYPATH }
PaymentGatewayData.jsetstatic_PROXYPATH <- function(jvalue) { PaymentGatewayData.jclinit(); PaymentGatewayData.jcell_PROXYPATH <<- jvalue; invisible(jvalue) }
PaymentGatewayData.jstatic_PROXYUSERNAME <- function() { PaymentGatewayData.jclinit(); PaymentGatewayData.jcell_PROXYUSERNAME }
PaymentGatewayData.jsetstatic_PROXYUSERNAME <- function(jvalue) { PaymentGatewayData.jclinit(); PaymentGatewayData.jcell_PROXYUSERNAME <<- jvalue; invisible(jvalue) }
PaymentGatewayData.jstatic_PROXYPASSWORD <- function() { PaymentGatewayData.jclinit(); PaymentGatewayData.jcell_PROXYPASSWORD }
PaymentGatewayData.jsetstatic_PROXYPASSWORD <- function(jvalue) { PaymentGatewayData.jclinit(); PaymentGatewayData.jcell_PROXYPASSWORD <<- jvalue; invisible(jvalue) }
PaymentGatewayData.jstatic_PROXYPORT <- function() { PaymentGatewayData.jclinit(); PaymentGatewayData.jcell_PROXYPORT }
PaymentGatewayData.jsetstatic_PROXYPORT <- function(jvalue) { PaymentGatewayData.jclinit(); PaymentGatewayData.jcell_PROXYPORT <<- jvalue; invisible(jvalue) }
PaymentGatewayData.jstatic_PROXYTIMEOUT <- function() { PaymentGatewayData.jclinit(); PaymentGatewayData.jcell_PROXYTIMEOUT }
PaymentGatewayData.jsetstatic_PROXYTIMEOUT <- function(jvalue) { PaymentGatewayData.jclinit(); PaymentGatewayData.jcell_PROXYTIMEOUT <<- jvalue; invisible(jvalue) }
PaymentGatewayData.jstatic_SPECIAL1 <- function() { PaymentGatewayData.jclinit(); PaymentGatewayData.jcell_SPECIAL1 }
PaymentGatewayData.jsetstatic_SPECIAL1 <- function(jvalue) { PaymentGatewayData.jclinit(); PaymentGatewayData.jcell_SPECIAL1 <<- jvalue; invisible(jvalue) }
PaymentGatewayData.jstatic_SPECIAL2 <- function() { PaymentGatewayData.jclinit(); PaymentGatewayData.jcell_SPECIAL2 }
PaymentGatewayData.jsetstatic_SPECIAL2 <- function(jvalue) { PaymentGatewayData.jclinit(); PaymentGatewayData.jcell_SPECIAL2 <<- jvalue; invisible(jvalue) }
PaymentGatewayData.jstatic_SPECIAL3 <- function() { PaymentGatewayData.jclinit(); PaymentGatewayData.jcell_SPECIAL3 }
PaymentGatewayData.jsetstatic_SPECIAL3 <- function(jvalue) { PaymentGatewayData.jclinit(); PaymentGatewayData.jcell_SPECIAL3 <<- jvalue; invisible(jvalue) }
PaymentGatewayData.jstatic_SPECIAL4 <- function() { PaymentGatewayData.jclinit(); PaymentGatewayData.jcell_SPECIAL4 }
PaymentGatewayData.jsetstatic_SPECIAL4 <- function(jvalue) { PaymentGatewayData.jclinit(); PaymentGatewayData.jcell_SPECIAL4 <<- jvalue; invisible(jvalue) }
PaymentGatewayData.jstatic_SPECIAL5 <- function() { PaymentGatewayData.jclinit(); PaymentGatewayData.jcell_SPECIAL5 }
PaymentGatewayData.jsetstatic_SPECIAL5 <- function(jvalue) { PaymentGatewayData.jclinit(); PaymentGatewayData.jcell_SPECIAL5 <<- jvalue; invisible(jvalue) }
PaymentGatewayData.jstatic_SPECIAL6 <- function() { PaymentGatewayData.jclinit(); PaymentGatewayData.jcell_SPECIAL6 }
PaymentGatewayData.jsetstatic_SPECIAL6 <- function(jvalue) { PaymentGatewayData.jclinit(); PaymentGatewayData.jcell_SPECIAL6 <<- jvalue; invisible(jvalue) }
PaymentGatewayData.jstatic_SPECIAL7 <- function() { PaymentGatewayData.jclinit(); PaymentGatewayData.jcell_SPECIAL7 }
PaymentGatewayData.jsetstatic_SPECIAL7 <- function(jvalue) { PaymentGatewayData.jclinit(); PaymentGatewayData.jcell_SPECIAL7 <<- jvalue; invisible(jvalue) }
PaymentGatewayData.jstatic_SPECIAL8 <- function() { PaymentGatewayData.jclinit(); PaymentGatewayData.jcell_SPECIAL8 }
PaymentGatewayData.jsetstatic_SPECIAL8 <- function(jvalue) { PaymentGatewayData.jclinit(); PaymentGatewayData.jcell_SPECIAL8 <<- jvalue; invisible(jvalue) }
PaymentGatewayData.jstatic_SPECIAL9 <- function() { PaymentGatewayData.jclinit(); PaymentGatewayData.jcell_SPECIAL9 }
PaymentGatewayData.jsetstatic_SPECIAL9 <- function(jvalue) { PaymentGatewayData.jclinit(); PaymentGatewayData.jcell_SPECIAL9 <<- jvalue; invisible(jvalue) }

PaymentGatewayData.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

PaymentGatewayData.jinit_1 <- function(this, value) {
    JObject.jinit_0(this)
    PaymentGatewayData.jfields(this)
        this$key <- value
    invisible(this)
}
PaymentGatewayData.jnew_1 <- function(jp1) { this <- JR.newObject(PaymentGatewayData.jclass); PaymentGatewayData.jinit_1(this, jp1); this }

PaymentGatewayData.jvm_toString_0 <- function(this) {
        return(this$key)
}
JR.defineMethod(PaymentGatewayData.jclass, "jm_toString_0", PaymentGatewayData.jvm_toString_0)



