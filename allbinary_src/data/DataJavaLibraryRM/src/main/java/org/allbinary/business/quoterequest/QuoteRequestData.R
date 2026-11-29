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
# package org.allbinary.business.quoterequest

QuoteRequestData.jclass <- JR.newClass("QuoteRequestData", function() JObject.jclass, function() list(),
    list(ID = NULL, PROJECT_INFO = NULL, CUSTOMER_COMMENTS = NULL, BUDGET = NULL, TIMEFRAME = NULL, COMMENTS = NULL), FALSE)
QuoteRequestData.jcell_instance <- NULL
QuoteRequestData.jclinitDone <- FALSE
QuoteRequestData.jclinit <- function() {
    if (!QuoteRequestData.jclinitDone) {
        QuoteRequestData.jclinitDone <<- TRUE
        QuoteRequestData.jcell_instance <<- QuoteRequestData.jnew_0()
    }
    invisible(NULL)
}
QuoteRequestData.jstatic_instance <- function() { QuoteRequestData.jclinit(); QuoteRequestData.jcell_instance }
QuoteRequestData.jsetstatic_instance <- function(jvalue) { QuoteRequestData.jclinit(); QuoteRequestData.jcell_instance <<- jvalue; invisible(jvalue) }

QuoteRequestData.jfields <- function(this) {
    this$ID <- "QUOTEREQUEST_ID"
    this$PROJECT_INFO <- "QUOTEREQUEST_PROJECT_INFO"
    this$CUSTOMER_COMMENTS <- "QUOTEREQUEST_CUSTOMER_COMMENTS"
    this$BUDGET <- "QUOTEREQUEST_BUDGET"
    this$TIMEFRAME <- "QUOTEREQUEST_TIMEFRAME"
    this$COMMENTS <- "QUOTEREQUEST_COMMENTS"
    invisible(NULL)
}

QuoteRequestData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    QuoteRequestData.jfields(this)
    invisible(this)
}
QuoteRequestData.jnew_0 <- function() { this <- JR.newObject(QuoteRequestData.jclass); QuoteRequestData.jinit_0(this); this }

QuoteRequestData.jm_getInstance_0 <- function() {
        return(QuoteRequestData.jstatic_instance())
}



