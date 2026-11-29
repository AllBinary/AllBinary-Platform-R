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

OrderHelper.jclass <- JR.newClass("OrderHelper", function() TagHelper.jclass, function() list(),
    list(logUtil = NULL, weblisketSession = NULL, storeFrontInterface = NULL, propertiesHashMap = NULL, pageContext = NULL, request = NULL), FALSE)
OrderHelper.jclinitDone <- FALSE
OrderHelper.jclinit <- function() {
    if (!OrderHelper.jclinitDone) {
        OrderHelper.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

OrderHelper.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

OrderHelper.jinit_2 <- function(this, propertiesHashMap, pageContext) {
    TagHelper.jinit_0(this)
    OrderHelper.jfields(this)
        this$propertiesHashMap <- propertiesHashMap
        this$pageContext <- pageContext
        this$request <- JR.send(pageContext, "jm_getRequest_0")
        storeName <- JR.send(propertiesHashMap, "jm_get_1", JR.get(StoreFrontData.jm_getInstance_0(), "NAME"))
        if (!JR.send(StringValidationUtil.jm_getInstance_0(), "jm_isEmpty_1", storeName)) {
            this$storeFrontInterface <- StoreFrontFactory.jm_getInstance_1(storeName)
        }
        this$weblisketSession <- WeblisketSession.jnew_2(this$propertiesHashMap, this$pageContext)
    invisible(this)
}
OrderHelper.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(OrderHelper.jclass); OrderHelper.jinit_2(this, jp1, jp2); this }

OrderHelper.jvm_setPaymentGateway_0 <- function(this) {
        jcaught1 <- tryCatch({
            paymentGatewayBoolean <- FALSE
            orderInterface <- JR.send(this$weblisketSession, "jm_getOrder_0")
            requestPaymentGateway <- JR.send(this$request, "jm_getParameter_1", JR.toString(PaymentGatewayData.jstatic_NAME()))
            if (!JR.send(StringValidationUtil.jm_getInstance_0(), "jm_isEmpty_1", requestPaymentGateway)) {
                JR.send(this$weblisketSession, "jm_setPaymentMethod_1", requestPaymentGateway)
                JR.send(orderInterface, "jm_setPaymentMethod_1", requestPaymentGateway)
                paymentGatewayBoolean <- TRUE
            }
            paymentGatewayEntityInterface <- PaymentGatewayEntityFactory.jm_getInstance_0()
            paymentTypeVector <- JR.send(paymentGatewayEntityInterface, "jm_findPaymentTypeVectorByStore_1", JR.send(this$weblisketSession, "jm_getStoreName_0"))
            if (JR.send(paymentTypeVector, "jm_size_0") == 1) {
                paymentType <- JR.send(paymentTypeVector, "jm_get_1", 0)
                paymentGatewayInterface <- JR.send(paymentGatewayEntityInterface, "jm_getPaymentGatewayInterface_2", JR.send(this$weblisketSession, "jm_getStoreName_0"), paymentType)
                paymentGateway <- JR.send(paymentGatewayInterface, "jm_getName_0")
                JR.send(this$weblisketSession, "jm_setPaymentMethod_1", paymentGateway)
                JR.send(orderInterface, "jm_setPaymentMethod_1", paymentGateway)
                paymentGatewayBoolean <- TRUE
            }
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGS"))) {
                stringBuffer <- StringMaker.jnew_0()
                JR.send(stringBuffer, "jm_append_1", "Successfully set PaymentGateway Order: ")
                JR.send(stringBuffer, "jm_append_1", JR.send(orderInterface, "jm_getId_0"))
                JR.send(stringBuffer, "jm_append_1", " to: ")
                JR.send(stringBuffer, "jm_append_1", JR.send(orderInterface, "jm_getPaymentMethod_0"))
                JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, "setPaymentGateway()")
            }
            return(paymentGatewayBoolean)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                stringBuffer <- StringMaker.jnew_0()
                JR.send(stringBuffer, "jm_append_1", "Failed to set PaymentGateway for Order: ")
                jcaught2 <- tryCatch({
                    orderInterface <- JR.send(this$weblisketSession, "jm_getOrder_0")
                    if (!is.null(orderInterface)) {
                        JR.send(stringBuffer, "jm_append_1", JR.send(orderInterface, "jm_getId_0"))
                        JR.send(stringBuffer, "jm_append_1", " to: ")
                        JR.send(stringBuffer, "jm_append_1", JR.send(orderInterface, "jm_getPaymentMethod_0"))
                    }
                    NULL
                }, error = function(jerror) JR.caught(jerror))
                if (!is.null(jcaught2)) {
                    if (JR.instanceOf(jcaught2, Exception.jclass)) {
                        ex <- jcaught2
                    JR.send(stringBuffer, "jm_append_1", " Exception Getting")
                    } else JR.throw(jcaught2)
                }
                JR.send(this$logUtil, "jm_put_4", JR.toString(stringBuffer), this, "setPaymentGateway()", e)
            }
            return(FALSE)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(OrderHelper.jclass, "jm_setPaymentGateway_0", OrderHelper.jvm_setPaymentGateway_0)

OrderHelper.jvm_process_0 <- function(this) {
        jcaught1 <- tryCatch({
            order <- JR.send(this$weblisketSession, "jm_getOrder_0")
            JR.send(order, "jm_setStoreName_1", JR.send(this$storeFrontInterface, "jm_getName_0"))
            result <- JR.send(OrderProcessorUtil.jm_getInstance_0(), "jm_process_2", JR.send(this$weblisketSession, "jm_getUserName_0"), order)
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGS"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat("Successfully Processed Order: ", JR.str(result)), this, "processOrder()")
            }
            return(result)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            stringBuffer <- StringMaker.jnew_0()
            JR.send(stringBuffer, "jm_append_1", "Failed to Process Order: ")
            jcaught2 <- tryCatch({
                JR.send(stringBuffer, "jm_append_1", JR.send(JR.send(this$weblisketSession, "jm_getOrder_0"), "jm_getId_0"))
                NULL
            }, error = function(jerror) JR.caught(jerror))
            if (!is.null(jcaught2)) {
                if (JR.instanceOf(jcaught2, Exception.jclass)) {
                    ex <- jcaught2
                JR.send(stringBuffer, "jm_append_1", " Exception Getting Id")
                } else JR.throw(jcaught2)
            }
            error <- JR.toString(stringBuffer)
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "PROCESS"), e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(OrderHelper.jclass, "jm_process_0", OrderHelper.jvm_process_0)



