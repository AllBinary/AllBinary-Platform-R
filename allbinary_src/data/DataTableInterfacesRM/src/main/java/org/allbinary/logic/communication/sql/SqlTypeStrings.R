# Generated Code Do Not Modify
# package org.allbinary.logic.communication.sql

SqlTypeStrings.jclass <- JR.newClass("SqlTypeStrings", function() JObject.jclass, function() list(),
    list(CHAR_COLUMN = NULL, INT_COLUMN = NULL, MAX_SIZE = NULL, SIXTY_SIZE = NULL, NOT_NULL = NULL, ONE_SIZE = NULL, TWO_SIZE = NULL, THREE_SIZE = NULL, SIX_SIZE = NULL, ELEVEN_SIZE = NULL, TWELVE_SIZE = NULL, ONE_KB_CHAR_COLUMN = NULL, MAX_CHAR_COLUMN = NULL, MAX_CHAR_COLUMN_NOT_NULL = NULL, SIXTY_CHAR_COLUMN_NOT_NULL = NULL, ONE_CHAR_COLUMN_NOT_NULL = NULL, SIX_CHAR_COLUMN_NOT_NULL = NULL, TWELVE_CHAR_COLUMN_NOT_NULL = NULL, TWO_INT_NOT_NULL = NULL, THREE_INT_NOT_NULL = NULL, FOUR_INT_NOT_NULL = NULL, MAX_INT_NOT_NULL = NULL, MAX_INT_UNSIGNED = NULL, MAX_INT_UNSIGNED_NOT_NULL = NULL, MAX_BIG_INT_NOT_NULL = NULL, MAX_BIG_INT_UNSIGNED = NULL, MAX_BIG_INT_UNSIGNED_NOT_NULL = NULL, MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL = NULL, LONG_BLOB = NULL, BLOB = NULL, BLOB_NOT_NULL = NULL), FALSE)
SqlTypeStrings.jcell_instance <- NULL
SqlTypeStrings.jclinitDone <- FALSE
SqlTypeStrings.jclinit <- function() {
    if (!SqlTypeStrings.jclinitDone) {
        SqlTypeStrings.jclinitDone <<- TRUE
        SqlTypeStrings.jcell_instance <<- SqlTypeStrings.jnew_0()
    }
    invisible(NULL)
}
SqlTypeStrings.jstatic_instance <- function() { SqlTypeStrings.jclinit(); SqlTypeStrings.jcell_instance }
SqlTypeStrings.jsetstatic_instance <- function(jvalue) { SqlTypeStrings.jclinit(); SqlTypeStrings.jcell_instance <<- jvalue; invisible(jvalue) }

SqlTypeStrings.jfields <- function(this) {
    this$CHAR_COLUMN <- "VARCHAR"
    this$INT_COLUMN <- "VARCHAR"
    this$MAX_SIZE <- "(255)"
    this$SIXTY_SIZE <- "(60)"
    this$NOT_NULL <- "NOT NULL"
    this$ONE_SIZE <- "(1)"
    this$TWO_SIZE <- "(2)"
    this$THREE_SIZE <- "(3)"
    this$SIX_SIZE <- "(6)"
    this$ELEVEN_SIZE <- "(11)"
    this$TWELVE_SIZE <- "(12)"
    this$ONE_KB_CHAR_COLUMN <- JR.toString(JR.send(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "SPACE")), "jm_append_1", this$CHAR_COLUMN), "jm_append_1", "(1024)"), "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "COMMA_SEP")))
    this$MAX_CHAR_COLUMN <- JR.toString(JR.send(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "SPACE")), "jm_append_1", this$CHAR_COLUMN), "jm_append_1", this$MAX_SIZE), "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "COMMA_SEP")))
    this$MAX_CHAR_COLUMN_NOT_NULL <- JR.toString(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "SPACE")), "jm_append_1", this$CHAR_COLUMN), "jm_append_1", this$MAX_SIZE), "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "SPACE")), "jm_append_1", this$NOT_NULL), "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "COMMA_SEP")))
    this$SIXTY_CHAR_COLUMN_NOT_NULL <- JR.toString(JR.send(JR.send(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "SPACE")), "jm_append_1", this$CHAR_COLUMN), "jm_append_1", this$SIXTY_SIZE), "jm_append_1", this$NOT_NULL), "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "COMMA_SEP")))
    this$ONE_CHAR_COLUMN_NOT_NULL <- JR.toString(JR.send(JR.send(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "SPACE")), "jm_append_1", this$CHAR_COLUMN), "jm_append_1", this$ONE_SIZE), "jm_append_1", this$NOT_NULL), "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "COMMA_SEP")))
    this$SIX_CHAR_COLUMN_NOT_NULL <- JR.toString(JR.send(JR.send(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "SPACE")), "jm_append_1", this$CHAR_COLUMN), "jm_append_1", this$SIX_SIZE), "jm_append_1", this$NOT_NULL), "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "COMMA_SEP")))
    this$TWELVE_CHAR_COLUMN_NOT_NULL <- JR.toString(JR.send(JR.send(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "SPACE")), "jm_append_1", this$CHAR_COLUMN), "jm_append_1", this$TWELVE_SIZE), "jm_append_1", this$NOT_NULL), "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "COMMA_SEP")))
    this$TWO_INT_NOT_NULL <- " INT(2) NOT NULL, "
    this$THREE_INT_NOT_NULL <- " INT(3) NOT NULL, "
    this$FOUR_INT_NOT_NULL <- " INT(4) NOT NULL, "
    this$MAX_INT_NOT_NULL <- " INT(11) NOT NULL, "
    this$MAX_INT_UNSIGNED <- " INT(11) UNSIGNED, "
    this$MAX_INT_UNSIGNED_NOT_NULL <- " INT(11) UNSIGNED NOT NULL, "
    this$MAX_BIG_INT_NOT_NULL <- " BIGINT(19) NOT NULL, "
    this$MAX_BIG_INT_UNSIGNED <- " BIGINT(19) UNSIGNED, "
    this$MAX_BIG_INT_UNSIGNED_NOT_NULL <- " BIGINT(19) UNSIGNED NOT NULL, "
    this$MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL <- " BIGINT(19) UNSIGNED AUTO_INCREMENT NOT NULL,"
    this$LONG_BLOB <- " LONGBLOB, "
    this$BLOB <- " BLOB, "
    this$BLOB_NOT_NULL <- " BLOB NOT NULL, "
    invisible(NULL)
}
SqlTypeStrings.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    SqlTypeStrings.jfields(this)
    invisible(this)
}
SqlTypeStrings.jnew_0 <- function() { this <- JR.newObject(SqlTypeStrings.jclass); SqlTypeStrings.jinit_0(this); this }

SqlTypeStrings.jm_getInstance_0 <- function() {
        return(SqlTypeStrings.jstatic_instance())
}



