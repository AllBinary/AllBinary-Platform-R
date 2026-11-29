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
# package org.allbinary.logic.util.cache

CachePolicyFactory.jclass <- JR.newClass("CachePolicyFactory", function() JObject.jclass, function() list(),
    list(NAME = NULL, MAX_TIME_THOUSAND_MAX = NULL, THIRTY_MINUTES_TEN_THOUSAND_MAX = NULL, THIRTY_MINUTES_FIFTY_THOUSAND_MAX = NULL, ONE_MINUTE_FIVE_MAX = NULL, ONE_MINUTE_TEN_MAX = NULL, ONE_MINUTE_ONE_HUNDRED_MAX = NULL), FALSE)
CachePolicyFactory.jcell_instance <- NULL
CachePolicyFactory.jclinitDone <- FALSE
CachePolicyFactory.jclinit <- function() {
    if (!CachePolicyFactory.jclinitDone) {
        CachePolicyFactory.jclinitDone <<- TRUE
        CachePolicyFactory.jcell_instance <<- CachePolicyFactory.jnew_0()
    }
    invisible(NULL)
}
CachePolicyFactory.jstatic_instance <- function() { CachePolicyFactory.jclinit(); CachePolicyFactory.jcell_instance }
CachePolicyFactory.jsetstatic_instance <- function(jvalue) { CachePolicyFactory.jclinit(); CachePolicyFactory.jcell_instance <<- jvalue; invisible(jvalue) }

CachePolicyFactory.jfields <- function(this) {
    this$NAME <- "lru"
    this$MAX_TIME_THOUSAND_MAX <- CachePolicy.jnew_3(this$NAME, Long.jstatic_MAX_VALUE(), 1000)
    this$THIRTY_MINUTES_TEN_THOUSAND_MAX <- CachePolicy.jnew_3(this$NAME, JR.imul(JR.imul(1000, 60), 30), 10000)
    this$THIRTY_MINUTES_FIFTY_THOUSAND_MAX <- CachePolicy.jnew_3(this$NAME, JR.imul(JR.imul(1000, 60), 30), 100000)
    this$ONE_MINUTE_FIVE_MAX <- CachePolicy.jnew_3(this$NAME, JR.imul(JR.imul(1000, 60), 1), 5)
    this$ONE_MINUTE_TEN_MAX <- CachePolicy.jnew_3(this$NAME, JR.imul(JR.imul(1000, 60), 1), 10)
    this$ONE_MINUTE_ONE_HUNDRED_MAX <- CachePolicy.jnew_3(this$NAME, JR.imul(JR.imul(1000, 60), 1), 100)
    invisible(NULL)
}
CachePolicyFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    CachePolicyFactory.jfields(this)
    invisible(this)
}
CachePolicyFactory.jnew_0 <- function() { this <- JR.newObject(CachePolicyFactory.jclass); CachePolicyFactory.jinit_0(this); this }

CachePolicyFactory.jm_getInstance_0 <- function() {
        return(CachePolicyFactory.jstatic_instance())
}



