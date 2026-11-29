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
# package views.admin.orderhistory

DateRangeOrderHistoryView.jclass <- JR.newClass("DateRangeOrderHistoryView", function() HttpStoreComponentView.jclass, function() list(ValidationComponentInterface.jclass, DomNodeInterface.jclass),
    list(logUtil = NULL, VIEWALLORDERS = NULL, VIEWORDERSINLASTHOUR = NULL, VIEWORDERSINLASTDAY = NULL, VIEWORDERSINLASTWEEK = NULL, VIEWORDERSINLAST30DAYS = NULL, request = NULL, shipped = NULL, partiallyShipped = NULL, processing = NULL, preprocessing = NULL, cancelled = NULL, dateType = NULL, toDate = NULL, fromDate = NULL, fromYear = NULL, fromMonth = NULL, fromDay = NULL, fromHour = NULL, toYear = NULL, toMonth = NULL, toDay = NULL, toHour = NULL, command = NULL, ON = NULL, MAXLEN = 0), FALSE)
DateRangeOrderHistoryView.jclinitDone <- FALSE
DateRangeOrderHistoryView.jclinit <- function() {
    if (!DateRangeOrderHistoryView.jclinitDone) {
        DateRangeOrderHistoryView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

DateRangeOrderHistoryView.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$VIEWALLORDERS <- "View All"
    this$VIEWORDERSINLASTHOUR <- "Last Hour"
    this$VIEWORDERSINLASTDAY <- "Last Day"
    this$VIEWORDERSINLASTWEEK <- "Last Week"
    this$VIEWORDERSINLAST30DAYS <- "30 Days"
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    this$ON <- "on"
    this$MAXLEN <- 15
    invisible(NULL)
}

DateRangeOrderHistoryView.jinit_1 <- function(this, transformInfoInterface) {
        HttpStoreComponentView.jinit_1(this, transformInfoInterface)
        DateRangeOrderHistoryView.jfields(this)
        this$request <- JR.send(JR.send(this, "jm_getPageContext_0"), "jm_getRequest_0")
        JR.send(this, "jm_getFormData_0")
    invisible(this)
}
DateRangeOrderHistoryView.jnew_1 <- function(jp1) { this <- JR.newObject(DateRangeOrderHistoryView.jclass); DateRangeOrderHistoryView.jinit_1(this, jp1); this }

DateRangeOrderHistoryView.jvm_getFormData_0 <- function(this) {
        this$dateType <- JR.send(this$request, "jm_getParameter_1", OrderHistoryData.jstatic_DATETYPE())
        this$preprocessing <- JR.send(this$request, "jm_getParameter_1", OrderHistoryData.jstatic_PREPROCESSINGNAME())
        this$shipped <- JR.send(this$request, "jm_getParameter_1", OrderHistoryData.jstatic_SHIPPEDNAME())
        this$partiallyShipped <- JR.send(this$request, "jm_getParameter_1", OrderHistoryData.jstatic_PARTIALLYSHIPPEDNAME())
        this$processing <- JR.send(this$request, "jm_getParameter_1", OrderHistoryData.jstatic_PROCESSINGNAME())
        this$cancelled <- JR.send(this$request, "jm_getParameter_1", OrderHistoryData.jstatic_CANCELLEDNAME())
        this$fromYear <- JR.send(this$request, "jm_getParameter_1", OrderHistoryData.jstatic_FROMYEAR())
        this$fromMonth <- JR.send(this$request, "jm_getParameter_1", OrderHistoryData.jstatic_FROMMONTH())
        this$fromDay <- JR.send(this$request, "jm_getParameter_1", OrderHistoryData.jstatic_FROMDAY())
        this$fromHour <- JR.send(this$request, "jm_getParameter_1", OrderHistoryData.jstatic_FROMHOUR())
        this$toYear <- JR.send(this$request, "jm_getParameter_1", OrderHistoryData.jstatic_TOYEAR())
        this$toMonth <- JR.send(this$request, "jm_getParameter_1", OrderHistoryData.jstatic_TOMONTH())
        this$toDay <- JR.send(this$request, "jm_getParameter_1", OrderHistoryData.jstatic_TODAY())
        this$toHour <- JR.send(this$request, "jm_getParameter_1", OrderHistoryData.jstatic_TOHOUR())
        this$command <- JR.send(this$request, "jm_getParameter_1", GLOBALS2.jstatic_ADMINCOMMAND())
}
JR.defineMethod(DateRangeOrderHistoryView.jclass, "jm_getFormData_0", DateRangeOrderHistoryView.jvm_getFormData_0)

DateRangeOrderHistoryView.jvm_addDomNodeInterfaces_0 <- function(this) {
        JR.send(this, "jm_addDomNodeInterface_1", this)
}
JR.defineMethod(DateRangeOrderHistoryView.jclass, "jm_addDomNodeInterfaces_0", DateRangeOrderHistoryView.jvm_addDomNodeInterfaces_0)

DateRangeOrderHistoryView.jvm_view_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(this, "jm_addDomNodeInterfaces_0")
            return(JR.sendSuper(DateRangeOrderHistoryView.jclass, this, "jm_view_0"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAGHELPERERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "view()", e)
            }
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(DateRangeOrderHistoryView.jclass, "jm_view_0", DateRangeOrderHistoryView.jvm_view_0)

DateRangeOrderHistoryView.jvm_toXmlNode_1 <- function(this, document) {
        jcaught1 <- tryCatch({
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                stringBuffer <- StringMaker.jnew_0()
                JR.send(stringBuffer, "jm_append_1", "Attempt to View orders in (fromDate=")
                JR.send(stringBuffer, "jm_append_1", this$fromDate)
                JR.send(stringBuffer, "jm_append_1", ",toDate=")
                JR.send(stringBuffer, "jm_append_1", this$toDate)
                JR.send(stringBuffer, "jm_append_1", ") and status")
                JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, "view")
            }
            node <- JR.send(document, "jm_createElement_1", OrderData.jstatic_ORDERS())
            if (!is.null(this$preprocessing) && JR.compareTo(this$preprocessing, this$ON) == 0) {
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                    JR.send(this$logUtil, "jm_putF_3", "Adding Preprocessing Orders", this, "toXmlNode")
                }
                orderHistoryVector <- JR.send(OrderHistoryEntityFactory.jm_getInstance_0(), "jm_getOrders_3", OrderHistoryData.jstatic_PREPROCESSING(), this$fromDate, this$toDate)
                size <- JR.send(orderHistoryVector, "jm_size_0")
                {
                    index <- 0
                    while (index < size) {
                    orderHistory <- JR.send(orderHistoryVector, "jm_get_1", index)
                    JR.send(node, "jm_appendChild_1", JR.send(orderHistory, "jm_toXmlNode_1", document))
                        index <- JR.i32(index + 1)
                    }
                }
            }
            if (!is.null(this$shipped) && JR.compareTo(this$shipped, this$ON) == 0) {
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                    JR.send(this$logUtil, "jm_putF_3", "Adding Shipped Orders", this, "toXmlNode")
                }
                orderHistoryVector <- JR.send(OrderHistoryEntityFactory.jm_getInstance_0(), "jm_getOrders_3", OrderHistoryData.jstatic_SHIPPED(), this$fromDate, this$toDate)
                size <- JR.send(orderHistoryVector, "jm_size_0")
                {
                    index <- 0
                    while (index < size) {
                    orderHistory <- JR.send(orderHistoryVector, "jm_get_1", index)
                    JR.send(node, "jm_appendChild_1", JR.send(orderHistory, "jm_toXmlNode_1", document))
                        index <- JR.i32(index + 1)
                    }
                }
            }
            if (!is.null(this$partiallyShipped) && JR.compareTo(this$partiallyShipped, this$ON) == 0) {
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                    JR.send(this$logUtil, "jm_putF_3", "Adding Partially Shipped Orders", this, "toDomNode")
                }
                orderHistoryVector <- JR.send(OrderHistoryEntityFactory.jm_getInstance_0(), "jm_getOrders_3", OrderHistoryData.jstatic_PARTIALLYSHIPPED(), this$fromDate, this$toDate)
                size <- JR.send(orderHistoryVector, "jm_size_0")
                {
                    index <- 0
                    while (index < size) {
                    orderHistory <- JR.send(orderHistoryVector, "jm_get_1", index)
                    JR.send(node, "jm_appendChild_1", JR.send(orderHistory, "jm_toXmlNode_1", document))
                        index <- JR.i32(index + 1)
                    }
                }
            }
            if (!is.null(this$processing) && JR.compareTo(this$processing, this$ON) == 0) {
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                    JR.send(this$logUtil, "jm_putF_3", "Adding Processing Orders", this, "toXmlNode")
                }
                orderHistoryVector <- JR.send(OrderHistoryEntityFactory.jm_getInstance_0(), "jm_getOrders_3", OrderHistoryData.jstatic_PROCESSING(), this$fromDate, this$toDate)
                size <- JR.send(orderHistoryVector, "jm_size_0")
                {
                    index <- 0
                    while (index < size) {
                    orderHistory <- JR.send(orderHistoryVector, "jm_get_1", index)
                    JR.send(node, "jm_appendChild_1", JR.send(orderHistory, "jm_toXmlNode_1", document))
                        index <- JR.i32(index + 1)
                    }
                }
            }
            if (!is.null(this$cancelled) && JR.compareTo(this$cancelled, this$ON) == 0) {
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                    JR.send(this$logUtil, "jm_putF_3", "Adding Cancelled Orders", this, "view")
                }
                orderHistoryVector <- JR.send(OrderHistoryEntityFactory.jm_getInstance_0(), "jm_getOrders_3", OrderHistoryData.jstatic_CANCELLED(), this$fromDate, this$toDate)
                size <- JR.send(orderHistoryVector, "jm_size_0")
                {
                    index <- 0
                    while (index < size) {
                    orderHistory <- JR.send(orderHistoryVector, "jm_get_1", index)
                    JR.send(node, "jm_appendChild_1", JR.send(orderHistory, "jm_toXmlNode_1", document))
                        index <- JR.i32(index + 1)
                    }
                }
            }
            JR.send(node, "jm_appendChild_1", ModDomHelper.jm_createNameValueNodes_3(document, OrderHistoryData.jstatic_PREPROCESSINGNAME(), OrderHistoryData.jstatic_PREPROCESSING()))
            JR.send(node, "jm_appendChild_1", ModDomHelper.jm_createNameValueNodes_3(document, OrderHistoryData.jstatic_PROCESSINGNAME(), OrderHistoryData.jstatic_PROCESSING()))
            JR.send(node, "jm_appendChild_1", ModDomHelper.jm_createNameValueNodes_3(document, OrderHistoryData.jstatic_CANCELLEDNAME(), OrderHistoryData.jstatic_CANCELLED()))
            JR.send(node, "jm_appendChild_1", ModDomHelper.jm_createNameValueNodes_3(document, OrderHistoryData.jstatic_PARTIALLYSHIPPEDNAME(), OrderHistoryData.jstatic_PARTIALLYSHIPPED()))
            JR.send(node, "jm_appendChild_1", ModDomHelper.jm_createNameValueNodes_3(document, OrderHistoryData.jstatic_SHIPPEDNAME(), OrderHistoryData.jstatic_SHIPPED()))
            JR.send(node, "jm_appendChild_1", ModDomHelper.jm_createNameValueNodes_3(document, GLOBALS2.jstatic_VIEWNAME(), GLOBALS2.jstatic_VIEW()))
            return(node)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "XSLLOGGINGERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "FAILURE"), this, "toXmlNode", e)
            }
            return(NULL)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(DateRangeOrderHistoryView.jclass, "jm_toXmlNode_1", DateRangeOrderHistoryView.jvm_toXmlNode_1)

DateRangeOrderHistoryView.jvm_isValid_0 <- function(this) {
        jcaught1 <- tryCatch({
            isValid <- TRUE
            if (is.null(this$dateType) || (JR.compareTo(this$dateType, OrderHistoryData.jstatic_TYPELONG()) != 0 && JR.compareTo(this$dateType, OrderHistoryData.jstatic_TYPECAESAR()) != 0)) {
                isValid <- FALSE
            }
            if (!is.null(this$dateType)) {
                if (JR.compareTo(this$dateType, OrderHistoryData.jstatic_TYPELONG()) == 0) {
                    calendar <- Calendar.jm_getInstance_0()
                    currentTime <- JR.send(calendar, "jm_getTimeInMillis_0")
                    rangeDate <- JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")
                    if (JR.compareTo(this$command, this$VIEWORDERSINLASTHOUR) == 0) {
                        oneHour <- JR.i64(JR.i64(60 * 60) * 1000)
                        rangeDate <- JR.toString(oneHour)
                    } else if (JR.compareTo(this$command, this$VIEWORDERSINLASTDAY) == 0) {
                        oneDay <- JR.i64(JR.i64(JR.i64(24 * 60) * 60) * 1000)
                        rangeDate <- JR.toString(oneDay)
                    } else if (JR.compareTo(this$command, this$VIEWORDERSINLASTWEEK) == 0) {
                        oneWeek <- JR.i64(JR.i64(JR.i64(JR.i64(7 * 24) * 60) * 60) * 1000)
                        rangeDate <- JR.toString(oneWeek)
                    } else if (JR.compareTo(this$command, this$VIEWORDERSINLAST30DAYS) == 0) {
                        thirtyDays <- JR.i64(JR.i64(JR.i64(JR.i64(30 * 24) * 60) * 60) * 1000)
                        rangeDate <- JR.toString(thirtyDays)
                    } else if (JR.compareTo(this$command, this$VIEWALLORDERS) == 0) {
                        rangeDate <- JR.toString(currentTime)
                    }
                    rangeDateLong <- JR.send(rangeDate, "jm_longValue_0")
                    this$fromDate <- JR.toString(JR.i64(currentTime - rangeDateLong))
                    time <- JR.newString(JR.toString(currentTime))
                    this$toDate <- time
                } else if (JR.compareTo(this$dateType, OrderHistoryData.jstatic_TYPECAESAR()) == 0) {
                    calendar <- Calendar.jm_getInstance_0()
                    JR.send(TimeUtil.jm_getInstance_0(), "jm_setCalendar_5", calendar, this$fromYear, this$fromMonth, this$fromDay, this$fromHour)
                    this$fromDate <- JR.toString(JR.send(calendar, "jm_getTimeInMillis_0"))
                    JR.send(TimeUtil.jm_getInstance_0(), "jm_setCalendar_5", calendar, this$toYear, this$toMonth, this$toDay, this$toHour)
                    this$toDate <- JR.toString(JR.send(calendar, "jm_getTimeInMillis_0"))
                }
                if (JR.send(StringValidationUtil.jm_getInstance_0(), "jm_isEmpty_1", this$toDate) || JR.length(this$toDate) > this$MAXLEN) {
                    isValid <- FALSE
                }
                if (JR.send(StringValidationUtil.jm_getInstance_0(), "jm_isEmpty_1", this$fromDate) || JR.length(this$fromDate) > this$MAXLEN) {
                    isValid <- FALSE
                }
            }
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                stringBuffer <- StringMaker.jnew_0()
                JR.send(stringBuffer, "jm_append_1", "Attempt to View orders in (fromDate=")
                JR.send(stringBuffer, "jm_append_1", this$fromDate)
                JR.send(stringBuffer, "jm_append_1", ",toDate=")
                JR.send(stringBuffer, "jm_append_1", this$toDate)
                JR.send(stringBuffer, "jm_append_1", ")")
                JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, JR.get(this$commonStrings, "IS_VALID"))
            }
            return(isValid)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                JR.send(this$logUtil, "jm_put_4", "Exception in validation", this, JR.get(this$commonStrings, "IS_VALID"), e)
            }
            return(FALSE)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(DateRangeOrderHistoryView.jclass, "jm_isValid_0", DateRangeOrderHistoryView.jvm_isValid_0)

DateRangeOrderHistoryView.jvm_toValidationInfoDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(DateRangeOrderHistoryView.jclass, "jm_toValidationInfoDoc_0", DateRangeOrderHistoryView.jvm_toValidationInfoDoc_0)

DateRangeOrderHistoryView.jvm_toValidationInfoNode_1 <- function(this, document) {
        return(NULL)
}
JR.defineMethod(DateRangeOrderHistoryView.jclass, "jm_toValidationInfoNode_1", DateRangeOrderHistoryView.jvm_toValidationInfoNode_1)

DateRangeOrderHistoryView.jvm_validationInfo_0 <- function(this) {
        jcaught1 <- tryCatch({
            result <- StringMaker.jnew_0()
            if (is.null(this$dateType) || (JR.compareTo(this$dateType, OrderHistoryData.jstatic_TYPELONG()) != 0 && JR.compareTo(this$dateType, OrderHistoryData.jstatic_TYPECAESAR()) != 0)) {
                JR.send(result, "jm_append_1", "DATETYPE not recognized")
            }
            if (JR.send(StringValidationUtil.jm_getInstance_0(), "jm_isEmpty_1", this$toDate) || JR.length(this$toDate) > this$MAXLEN) {
                JR.send(result, "jm_append_1", "Invalid To Date")
            }
            if (JR.send(StringValidationUtil.jm_getInstance_0(), "jm_isEmpty_1", this$fromDate) || JR.length(this$fromDate) > this$MAXLEN) {
                JR.send(result, "jm_append_1", "Invalid From Date")
            }
            return(JR.toString(result))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEWERROR"))) {
                JR.send(this$logUtil, "jm_put_4", "Failed to generate validation error info", this, "validationInfo()", e)
            }
            return("Error Getting Validation Info")
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(DateRangeOrderHistoryView.jclass, "jm_validationInfo_0", DateRangeOrderHistoryView.jvm_validationInfo_0)

DateRangeOrderHistoryView.jvm_getTransformInfoInterface_0 <- function(this) {
        return(JR.sendSuper(DateRangeOrderHistoryView.jclass, this, "jm_getTransformInfoInterface_0"))
}
JR.defineMethod(DateRangeOrderHistoryView.jclass, "jm_getTransformInfoInterface_0", DateRangeOrderHistoryView.jvm_getTransformInfoInterface_0)



