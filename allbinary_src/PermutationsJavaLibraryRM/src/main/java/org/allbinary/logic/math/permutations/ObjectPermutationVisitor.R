# Generated Code Do Not Modify
# package org.allbinary.logic.math.permutations

ObjectPermutationVisitor.jclass <- JR.newClass("ObjectPermutationVisitor", function() Visitor.jclass, function() list(),
    list(data = NULL, stringBuilder = NULL), FALSE)
ObjectPermutationVisitor.jclinitDone <- FALSE
ObjectPermutationVisitor.jclinit <- function() {
    if (!ObjectPermutationVisitor.jclinitDone) {
        ObjectPermutationVisitor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ObjectPermutationVisitor.jfields <- function(this) {
    invisible(NULL)
    this$stringBuilder <- StringMaker.jnew_0()
    invisible(NULL)
}

ObjectPermutationVisitor.jinit_1 <- function(this, data) {
    Visitor.jinit_0(this)
    ObjectPermutationVisitor.jfields(this)
        this$data <- data
    invisible(this)
}
ObjectPermutationVisitor.jnew_1 <- function(jp1) { this <- JR.newObject(ObjectPermutationVisitor.jclass); ObjectPermutationVisitor.jinit_1(this, jp1); this }

ObjectPermutationVisitor.jvm_visit_1 <- function(this, anyType) {
        JR.send(this$stringBuilder, "jm_delete_2", 0, JR.send(this$stringBuilder, "jm_length_0"))
        JR.send(this, "jm_print_2", this$data, this$stringBuilder)
        return(JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))
}
JR.defineMethod(ObjectPermutationVisitor.jclass, "jm_visit_1", ObjectPermutationVisitor.jvm_visit_1)

ObjectPermutationVisitor.jvm_print_1 <- function(this, data) {
        stringBuilder <- StringMaker.jnew_0()
        JR.send(this, "jm_print_2", data, stringBuilder)
}
JR.defineMethod(ObjectPermutationVisitor.jclass, "jm_print_1", ObjectPermutationVisitor.jvm_print_1)

ObjectPermutationVisitor.jvm_print_2 <- function(this, data, stringBuilder) {
        tsUtil <- TsUtil.jm_getInstance_0()
        size <- JR.alength(data)
        {
            i <- 0
            while (i < size) {
            JR.send(stringBuilder, "jm_appendint_1", JR.send(tsUtil, "jm_hashCode_1", JR.aget(data, i)))
            JR.send(stringBuilder, "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "SPACE"))
                i <- JR.i32(i + 1)
            }
        }
        JR.println(JR.str(JR.toString(stringBuilder)))
}
JR.defineMethod(ObjectPermutationVisitor.jclass, "jm_print_2", ObjectPermutationVisitor.jvm_print_2)



