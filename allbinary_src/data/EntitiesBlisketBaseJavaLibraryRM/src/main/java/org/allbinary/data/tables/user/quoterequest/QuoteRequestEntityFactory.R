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
# package org.allbinary.data.tables.user.quoterequest

QuoteRequestEntityFactory.jclass <- JR.newClass("QuoteRequestEntityFactory", function() JObject.jclass, function() list(),
    list(logUtil = NULL), FALSE)
QuoteRequestEntityFactory.jcell_instance <- NULL
QuoteRequestEntityFactory.jclinitDone <- FALSE
QuoteRequestEntityFactory.jclinit <- function() {
    if (!QuoteRequestEntityFactory.jclinitDone) {
        QuoteRequestEntityFactory.jclinitDone <<- TRUE
        QuoteRequestEntityFactory.jcell_instance <<- QuoteRequestEntityFactory.jnew_0()
    }
    invisible(NULL)
}
QuoteRequestEntityFactory.jstatic_instance <- function() { QuoteRequestEntityFactory.jclinit(); QuoteRequestEntityFactory.jcell_instance }
QuoteRequestEntityFactory.jsetstatic_instance <- function(jvalue) { QuoteRequestEntityFactory.jclinit(); QuoteRequestEntityFactory.jcell_instance <<- jvalue; invisible(jvalue) }

QuoteRequestEntityFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

QuoteRequestEntityFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    QuoteRequestEntityFactory.jfields(this)
    invisible(this)
}
QuoteRequestEntityFactory.jnew_0 <- function() { this <- JR.newObject(QuoteRequestEntityFactory.jclass); QuoteRequestEntityFactory.jinit_0(this); this }

QuoteRequestEntityFactory.jm_getInstance_0 <- function() {
        return(QuoteRequestEntityFactory.jstatic_instance())
}

QuoteRequestEntityFactory.jvm_getQuoteRequestEntityInstance_0 <- function(this) {
        jcaught1 <- tryCatch({
            return(QuoteRequestEntity.jnew_0())
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            commonStrings <- CommonStrings.jm_getInstance_0()
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "ENTITYFACTORYERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, JR.get(commonStrings, "GET_INSTANCE"), e)
            }
            return(NULL)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(QuoteRequestEntityFactory.jclass, "jm_getQuoteRequestEntityInstance_0", QuoteRequestEntityFactory.jvm_getQuoteRequestEntityInstance_0)



