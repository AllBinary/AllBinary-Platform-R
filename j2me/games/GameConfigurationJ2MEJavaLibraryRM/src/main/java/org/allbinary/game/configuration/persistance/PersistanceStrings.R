# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.game.configuration.persistance

PersistanceStrings.jclass <- JR.newClass("PersistanceStrings", function() JObject.jclass, function() list(),
    list(SAVING = NULL, NUMBER_OF_RECORDS = NULL, LOADING_ID = NULL, LOAD_ALL = NULL, DELETING_WITH_ID = NULL, CLOSING_RECORDSTORE = NULL, NOT_SAVING = NULL, ERROR_LOADING = NULL, ERROR_LOADING_ID = NULL, ID = NULL, GAME_ACTION_INPUT = NULL), FALSE)
PersistanceStrings.jcell_instance <- NULL
PersistanceStrings.jclinitDone <- FALSE
PersistanceStrings.jclinit <- function() {
    if (!PersistanceStrings.jclinitDone) {
        PersistanceStrings.jclinitDone <<- TRUE
        PersistanceStrings.jcell_instance <<- PersistanceStrings.jnew_0()
    }
    invisible(NULL)
}
PersistanceStrings.jstatic_instance <- function() { PersistanceStrings.jclinit(); PersistanceStrings.jcell_instance }
PersistanceStrings.jsetstatic_instance <- function(jvalue) { PersistanceStrings.jclinit(); PersistanceStrings.jcell_instance <<- jvalue; invisible(jvalue) }

PersistanceStrings.jfields <- function(this) {
    this$SAVING <- "Saving: "
    this$NUMBER_OF_RECORDS <- "Number of records: "
    this$LOADING_ID <- "Loading data with id: "
    this$LOAD_ALL <- "loadAll"
    this$DELETING_WITH_ID <- "Deleting data with id: "
    this$CLOSING_RECORDSTORE <- "Closing RecordStore"
    this$NOT_SAVING <- "Not Saving: "
    this$ERROR_LOADING <- "Error Loading gameActionInput: "
    this$ERROR_LOADING_ID <- "Error Loading id: "
    this$ID <- " id: "
    this$GAME_ACTION_INPUT <- " GameActionInput: "
    invisible(NULL)
}
PersistanceStrings.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    PersistanceStrings.jfields(this)
    invisible(this)
}
PersistanceStrings.jnew_0 <- function() { this <- JR.newObject(PersistanceStrings.jclass); PersistanceStrings.jinit_0(this); this }

PersistanceStrings.jm_getInstance_0 <- function() {
        return(PersistanceStrings.jstatic_instance())
}



