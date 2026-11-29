# Generated Code Do Not Modify
# package org.allbinary.logic.communication.sql

SqlStrings.jclass <- JR.newClass("SqlStrings", function() JObject.jclass, function() list(),
    list(CREATE_DATABASE = NULL, DROP_TABLE = NULL, CREATE_TABLE = NULL, START = NULL, SELECT = NULL, FROM = NULL, SELECT_ALL = NULL, WHERE = NULL, AND = NULL, UPDATE = NULL, SET = NULL, SELECT_ALL_FROM = NULL, DELETE = NULL, LIKE_QUOTE = NULL, INSERT_INTO = NULL, VALUES = NULL, ORDER_BY = NULL, COUNT = NULL, ASC = NULL, DESC = NULL, PRIMARY_KEY = NULL, END = NULL, EQUAL_QUOTE = NULL, CLOSE_QUOTE = NULL, EQUAL_QUOTE_NO_SPACE = NULL, ESCAPE = NULL, DOUBLE_ESCAPE = NULL, MORE_THAN_QUOTE = NULL, LESS_THAN_QUOTE = NULL, SINGLE_QUOTE_COMMA_SEP = NULL, ID = NULL, SQL_STATEMENT_LABEL = NULL, COLUMN_VALUE = NULL, CREATE_RETURN = NULL, FIELD_VALUE = NULL), FALSE)
SqlStrings.jcell_instance <- NULL
SqlStrings.jclinitDone <- FALSE
SqlStrings.jclinit <- function() {
    if (!SqlStrings.jclinitDone) {
        SqlStrings.jclinitDone <<- TRUE
        SqlStrings.jcell_instance <<- SqlStrings.jnew_0()
    }
    invisible(NULL)
}
SqlStrings.jstatic_instance <- function() { SqlStrings.jclinit(); SqlStrings.jcell_instance }
SqlStrings.jsetstatic_instance <- function(jvalue) { SqlStrings.jclinit(); SqlStrings.jcell_instance <<- jvalue; invisible(jvalue) }

SqlStrings.jfields <- function(this) {
    this$CREATE_DATABASE <- "CREATE DATABASE "
    this$DROP_TABLE <- "DROP TABLE "
    this$CREATE_TABLE <- "CREATE TABLE "
    this$START <- " ("
    this$SELECT <- "SELECT "
    this$FROM <- " FROM "
    this$SELECT_ALL <- "SELECT *"
    this$WHERE <- " WHERE "
    this$AND <- " AND "
    this$UPDATE <- "UPDATE "
    this$SET <- " SET "
    this$SELECT_ALL_FROM <- JR.concat(JR.str(this$SELECT_ALL), JR.str(this$FROM))
    this$DELETE <- "DELETE"
    this$LIKE_QUOTE <- " LIKE \""
    this$INSERT_INTO <- "INSERT INTO "
    this$VALUES <- " VALUES ('"
    this$ORDER_BY <- "ORDER BY"
    this$COUNT <- "COUNT("
    this$ASC <- "ASC"
    this$DESC <- "DESC"
    this$PRIMARY_KEY <- "PRIMARY KEY("
    this$END <- ") )"
    this$EQUAL_QUOTE <- " = \""
    this$CLOSE_QUOTE <- JR.get(CommonSeps.jm_getInstance_0(), "QUOTE")
    this$EQUAL_QUOTE_NO_SPACE <- "=\""
    this$ESCAPE <- "\\"
    this$DOUBLE_ESCAPE <- "\\\\"
    this$MORE_THAN_QUOTE <- " > \""
    this$LESS_THAN_QUOTE <- " < \""
    this$SINGLE_QUOTE_COMMA_SEP <- "','"
    this$ID <- "ID"
    this$SQL_STATEMENT_LABEL <- "SQL Statement: "
    this$COLUMN_VALUE <- "\nColumn Value: "
    this$CREATE_RETURN <- " Created Successfully"
    this$FIELD_VALUE <- "\nField Value: "
    invisible(NULL)
}
SqlStrings.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    SqlStrings.jfields(this)
    invisible(this)
}
SqlStrings.jnew_0 <- function() { this <- JR.newObject(SqlStrings.jclass); SqlStrings.jinit_0(this); this }

SqlStrings.jm_getInstance_0 <- function() {
        return(SqlStrings.jstatic_instance())
}



