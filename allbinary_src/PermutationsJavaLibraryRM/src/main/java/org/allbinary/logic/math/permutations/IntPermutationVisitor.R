# Generated Code Do Not Modify
# package org.allbinary.logic.math.permutations

IntPermutationVisitor.jclass <- JR.newClass("IntPermutationVisitor", function() Visitor.jclass, function() list(),
    list(data = NULL, stringBuilder = NULL), FALSE)
IntPermutationVisitor.jclinitDone <- FALSE
IntPermutationVisitor.jclinit <- function() {
    if (!IntPermutationVisitor.jclinitDone) {
        IntPermutationVisitor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

IntPermutationVisitor.jfields <- function(this) {
    invisible(NULL)
    this$stringBuilder <- StringMaker.jnew_0()
    invisible(NULL)
}

IntPermutationVisitor.jinit_1 <- function(this, data) {
    Visitor.jinit_0(this)
    IntPermutationVisitor.jfields(this)
        this$data <- data
    invisible(this)
}
IntPermutationVisitor.jnew_1 <- function(jp1) { this <- JR.newObject(IntPermutationVisitor.jclass); IntPermutationVisitor.jinit_1(this, jp1); this }

IntPermutationVisitor.jvm_visit_1 <- function(this, anyType) {
        JR.send(this$stringBuilder, "jm_delete_2", 0, JR.send(this$stringBuilder, "jm_length_0"))
        JR.send(this, "jm_print_2", this$data, this$stringBuilder)
        return(JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))
}
JR.defineMethod(IntPermutationVisitor.jclass, "jm_visit_1", IntPermutationVisitor.jvm_visit_1)

IntPermutationVisitor.jvm_print_1 <- function(this, data) {
        stringBuilder <- StringMaker.jnew_0()
        JR.send(this, "jm_print_2", data, stringBuilder)
}
JR.defineMethod(IntPermutationVisitor.jclass, "jm_print_1", IntPermutationVisitor.jvm_print_1)

IntPermutationVisitor.jvm_print_2 <- function(this, data, stringBuilder) {
        commonSeps <- CommonSeps.jm_getInstance_0()
        size <- JR.alength(data)
        {
            i <- 0
            while (i < size) {
            JR.send(stringBuilder, "jm_appendint_1", JR.aget(data, i))
            JR.send(stringBuilder, "jm_append_1", JR.get(commonSeps, "SPACE"))
                i <- JR.i32(i + 1)
            }
        }
        JR.println(JR.str(JR.toString(stringBuilder)))
}
JR.defineMethod(IntPermutationVisitor.jclass, "jm_print_2", IntPermutationVisitor.jvm_print_2)



