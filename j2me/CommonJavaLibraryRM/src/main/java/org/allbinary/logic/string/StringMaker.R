# Generated Code Do Not Modify
# package org.allbinary.logic.string

StringMaker.jclass <- JR.newClass("StringMaker", function() JObject.jclass, function() list(),
    list(charArray = NULL, currentLength = 0), FALSE)
StringMaker.jclinitDone <- FALSE
StringMaker.jclinit <- function() {
    if (!StringMaker.jclinitDone) {
        StringMaker.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

StringMaker.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

StringMaker.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    StringMaker.jfields(this)
        this$charArray <- JR.newArray(0, 20)
    invisible(this)
}
StringMaker.jnew_0 <- function() { this <- JR.newObject(StringMaker.jclass); StringMaker.jinit_0(this); this }

StringMaker.jvm_append_1 <- function(this, string) {
        stringLength <- JR.length(string)
        JR.send(this, "jm_ensureCapacity_1", JR.i32(this$currentLength + stringLength))
        JR.getChars(string, 0, stringLength, this$charArray, this$currentLength)
        this$currentLength <- JR.i32(this$currentLength + (stringLength))
        return(this)
}
JR.defineMethod(StringMaker.jclass, "jm_append_1", StringMaker.jvm_append_1)

StringMaker.jvm_appendchar_1 <- function(this, c) {
        JR.send(this, "jm_ensureCapacity_1", JR.i32(this$currentLength + 1))
        JR.aset(this$charArray, { jvalue <- this$currentLength; this$currentLength <- JR.i32(jvalue + 1); jvalue }, c)
        return(this)
}
JR.defineMethod(StringMaker.jclass, "jm_appendchar_1", StringMaker.jvm_appendchar_1)

StringMaker.jvm_appendCharArray_3 <- function(this, charArray, start, end) {
        JR.send(this, "jm_ensureCapacity_1", JR.i32(this$currentLength + (JR.i32(end - start))))
        {
            index <- start
            while (index < end) {
            JR.aset(this$charArray, { jvalue <- this$currentLength; this$currentLength <- JR.i32(jvalue + 1); jvalue }, JR.aget(charArray, index))
                index <- JR.i32(index + 1)
            }
        }
        return(this)
}
JR.defineMethod(StringMaker.jclass, "jm_appendCharArray_3", StringMaker.jvm_appendCharArray_3)

StringMaker.jvm_appendbyte_1 <- function(this, b) {
        JR.send(this, "jm_append_1", JR.str(b))
        return(this)
}
JR.defineMethod(StringMaker.jclass, "jm_appendbyte_1", StringMaker.jvm_appendbyte_1)

StringMaker.jvm_appendshort_1 <- function(this, b) {
        JR.send(this, "jm_append_1", JR.str(b))
        return(this)
}
JR.defineMethod(StringMaker.jclass, "jm_appendshort_1", StringMaker.jvm_appendshort_1)

StringMaker.jvm_appendint_1 <- function(this, i) {
        JR.send(this, "jm_append_1", JR.str(i))
        return(this)
}
JR.defineMethod(StringMaker.jclass, "jm_appendint_1", StringMaker.jvm_appendint_1)

StringMaker.jvm_appendlong_1 <- function(this, l) {
        JR.send(this, "jm_append_1", JR.str(l))
        return(this)
}
JR.defineMethod(StringMaker.jclass, "jm_appendlong_1", StringMaker.jvm_appendlong_1)

StringMaker.jvm_appendfloat_1 <- function(this, f) {
        JR.send(this, "jm_append_1", JR.float(f))
        return(this)
}
JR.defineMethod(StringMaker.jclass, "jm_appendfloat_1", StringMaker.jvm_appendfloat_1)

StringMaker.jvm_appendboolean_1 <- function(this, bool) {
        if (bool) {
            JR.send(this, "jm_ensureCapacity_1", JR.i32(this$currentLength + 4))
            JR.aset(this$charArray, { jvalue <- this$currentLength; this$currentLength <- JR.i32(jvalue + 1); jvalue }, utf8ToInt("t"))
            JR.aset(this$charArray, { jvalue <- this$currentLength; this$currentLength <- JR.i32(jvalue + 1); jvalue }, utf8ToInt("r"))
            JR.aset(this$charArray, { jvalue <- this$currentLength; this$currentLength <- JR.i32(jvalue + 1); jvalue }, utf8ToInt("u"))
            JR.aset(this$charArray, { jvalue <- this$currentLength; this$currentLength <- JR.i32(jvalue + 1); jvalue }, utf8ToInt("e"))
        } else {
            JR.send(this, "jm_ensureCapacity_1", JR.i32(this$currentLength + 5))
            JR.aset(this$charArray, { jvalue <- this$currentLength; this$currentLength <- JR.i32(jvalue + 1); jvalue }, utf8ToInt("f"))
            JR.aset(this$charArray, { jvalue <- this$currentLength; this$currentLength <- JR.i32(jvalue + 1); jvalue }, utf8ToInt("a"))
            JR.aset(this$charArray, { jvalue <- this$currentLength; this$currentLength <- JR.i32(jvalue + 1); jvalue }, utf8ToInt("l"))
            JR.aset(this$charArray, { jvalue <- this$currentLength; this$currentLength <- JR.i32(jvalue + 1); jvalue }, utf8ToInt("s"))
            JR.aset(this$charArray, { jvalue <- this$currentLength; this$currentLength <- JR.i32(jvalue + 1); jvalue }, utf8ToInt("e"))
        }
        return(this)
}
JR.defineMethod(StringMaker.jclass, "jm_appendboolean_1", StringMaker.jvm_appendboolean_1)

StringMaker.jvm_ensureCapacity_1 <- function(this, minSize) {
        oldCapacity <- JR.alength(this$charArray)
        if (minSize > oldCapacity) {
            newCapacity <- JR.imul(oldCapacity, 3)
            if (newCapacity < minSize) {
                newCapacity <- minSize
            }
            copy <- JR.newArray(0, newCapacity)
            min <- JR.send(this, "jm_min_2", JR.alength(this$charArray), newCapacity)
            System.jm_arraycopy_5(this$charArray, 0, copy, 0, min)
            this$charArray <- copy
        }
}
JR.defineMethod(StringMaker.jclass, "jm_ensureCapacity_1", StringMaker.jvm_ensureCapacity_1)

StringMaker.jvm_min_2 <- function(this, value, value2) {
        return((if ((value <= value2)) value else value2))
}
JR.defineMethod(StringMaker.jclass, "jm_min_2", StringMaker.jvm_min_2)

StringMaker.jvm_delete_2 <- function(this, start, end) {
        this$currentLength <- JR.i32(this$currentLength - ((JR.i32(end - start))))
        return(this)
}
JR.defineMethod(StringMaker.jclass, "jm_delete_2", StringMaker.jvm_delete_2)

StringMaker.jvm_length_0 <- function(this) {
        return(this$currentLength)
}
JR.defineMethod(StringMaker.jclass, "jm_length_0", StringMaker.jvm_length_0)

StringMaker.jvm_toString_0 <- function(this) {
        return(JR.newString(this$charArray, 0, this$currentLength))
}
JR.defineMethod(StringMaker.jclass, "jm_toString_0", StringMaker.jvm_toString_0)



