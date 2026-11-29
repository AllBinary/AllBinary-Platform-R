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
# package org.allbinary.business.entry

EntryData.jclass <- JR.newClass("EntryData", function() JObject.jclass, function() list(),
    list(ID = NULL, ENCRYPTION = NULL, TIMECREATED = NULL, LASTMODIFIED = NULL, DEFAULT = NULL, SPECIAL = NULL, ENABLE = NULL, YES = NULL, NO = NULL), FALSE)
EntryData.jcell_instance <- NULL
EntryData.jclinitDone <- FALSE
EntryData.jclinit <- function() {
    if (!EntryData.jclinitDone) {
        EntryData.jclinitDone <<- TRUE
        EntryData.jcell_instance <<- EntryData.jnew_0()
    }
    invisible(NULL)
}
EntryData.jstatic_instance <- function() { EntryData.jclinit(); EntryData.jcell_instance }
EntryData.jsetstatic_instance <- function(jvalue) { EntryData.jclinit(); EntryData.jcell_instance <<- jvalue; invisible(jvalue) }

EntryData.jfields <- function(this) {
    this$ID <- "ENTRY_ID"
    this$ENCRYPTION <- "ENTRY_ENCRYPTION"
    this$TIMECREATED <- "ENTRY_TIMECREATED"
    this$LASTMODIFIED <- "ENTRY_LASTMODIFIED"
    this$DEFAULT <- "ENTRY_DEFAULT"
    this$SPECIAL <- "ENTRY_SPECIAL"
    this$ENABLE <- "ENTRY_ENABLE"
    this$YES <- "Yes"
    this$NO <- "No"
    invisible(NULL)
}

EntryData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    EntryData.jfields(this)
    invisible(this)
}
EntryData.jnew_0 <- function() { this <- JR.newObject(EntryData.jclass); EntryData.jinit_0(this); this }

EntryData.jm_getInstance_0 <- function() {
        return(EntryData.jstatic_instance())
}



