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
# package org.allbinary.string

CommonSeps.jclass <- JR.newClass("CommonSeps", function() JObject.jclass, function() list(),
    list(NEW_LINE = NULL, SEMICOLON = NULL, EQUALS = NULL, SPACE = NULL, COMMA = NULL, COLON = NULL, PERIOD = NULL, UNDERSCORE = NULL, COLON_SEP = NULL, COMMA_SEP = NULL, PARENTHESIS_OPEN = NULL, PARENTHESIS_CLOSE = NULL, BRACE_OPEN = NULL, BRACE_CLOSE = NULL, BRACKET_OPEN = NULL, BRACKET_CLOSE = NULL, DASH = NULL, PERCENT = NULL, AMPERSAND = NULL, FORWARD_SLASH = NULL, BACK_SLASH = NULL, QUESTION = NULL, QUOTE = NULL, QUOTE_END = NULL, COMMENT = NULL, INDENT = NULL), FALSE)
CommonSeps.jcell_instance <- NULL
CommonSeps.jclinitDone <- FALSE
CommonSeps.jclinit <- function() {
    if (!CommonSeps.jclinitDone) {
        CommonSeps.jclinitDone <<- TRUE
        CommonSeps.jcell_instance <<- CommonSeps.jnew_0()
    }
    invisible(NULL)
}
CommonSeps.jstatic_instance <- function() { CommonSeps.jclinit(); CommonSeps.jcell_instance }
CommonSeps.jsetstatic_instance <- function(jvalue) { CommonSeps.jclinit(); CommonSeps.jcell_instance <<- jvalue; invisible(jvalue) }

CommonSeps.jfields <- function(this) {
    this$NEW_LINE <- "\n"
    this$SEMICOLON <- ";"
    this$EQUALS <- "="
    this$SPACE <- " "
    this$COMMA <- ","
    this$COLON <- ":"
    this$PERIOD <- "."
    this$UNDERSCORE <- "_"
    this$COLON_SEP <- JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", this$COLON), "jm_append_1", this$SPACE))
    this$COMMA_SEP <- JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", this$COMMA), "jm_append_1", this$SPACE))
    this$PARENTHESIS_OPEN <- "("
    this$PARENTHESIS_CLOSE <- ")"
    this$BRACE_OPEN <- "{"
    this$BRACE_CLOSE <- "}"
    this$BRACKET_OPEN <- "["
    this$BRACKET_CLOSE <- "]"
    this$DASH <- "-"
    this$PERCENT <- "%"
    this$AMPERSAND <- "&"
    this$FORWARD_SLASH <- "/"
    this$BACK_SLASH <- "\\"
    this$QUESTION <- "?"
    this$QUOTE <- "\""
    this$QUOTE_END <- "\","
    this$COMMENT <- "//"
    this$INDENT <- "    "
    invisible(NULL)
}
CommonSeps.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    CommonSeps.jfields(this)
    invisible(this)
}
CommonSeps.jnew_0 <- function() { this <- JR.newObject(CommonSeps.jclass); CommonSeps.jinit_0(this); this }

CommonSeps.jm_getInstance_0 <- function() {
        return(CommonSeps.jstatic_instance())
}



