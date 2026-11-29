# Generated Code Do Not Modify
# package org.allbinary.util

#This is a very fast and simple resizable list.
BasicArrayList.jclass <- JR.newClass("BasicArrayList", function() JObject.jclass, function() list(),
    list(arrayUtil = NULL, objectArray = NULL, currentIndex = 0), FALSE)
BasicArrayList.jcell_SIZE <- NULL
BasicArrayList.jclinitDone <- FALSE
BasicArrayList.jclinit <- function() {
    if (!BasicArrayList.jclinitDone) {
        BasicArrayList.jclinitDone <<- TRUE
        BasicArrayList.jcell_SIZE <<- ", Size: "
    }
    invisible(NULL)
}
BasicArrayList.jstatic_SIZE <- function() { BasicArrayList.jclinit(); BasicArrayList.jcell_SIZE }
BasicArrayList.jsetstatic_SIZE <- function(jvalue) { BasicArrayList.jclinit(); BasicArrayList.jcell_SIZE <<- jvalue; invisible(jvalue) }

BasicArrayList.jfields <- function(this) {
    this$arrayUtil <- ArrayUtil.jm_getInstance_0()
    invisible(NULL)
    this$currentIndex <- 0
    invisible(NULL)
}

BasicArrayList.jinit_1 <- function(this, objectArray) {
    JObject.jinit_0(this)
    BasicArrayList.jfields(this)
        this$objectArray <- objectArray
    invisible(this)
}
BasicArrayList.jnew_1 <- function(jp1) { this <- JR.newObject(BasicArrayList.jclass); BasicArrayList.jinit_1(this, jp1); this }

BasicArrayList.jvm_addAt_2 <- function(this, index, element) {
        if (index > this$currentIndex || index < 0) {
            stringBuffer <- StringMaker.jnew_0()
            JR.send(stringBuffer, "jm_append_1", JR.get(CommonLabels.jm_getInstance_0(), "INDEX_LABEL"))
            JR.send(stringBuffer, "jm_appendint_1", index)
            JR.send(stringBuffer, "jm_append_1", BasicArrayList.jstatic_SIZE())
            JR.send(stringBuffer, "jm_appendint_1", this$currentIndex)
            JR.throw(IndexOutOfBoundsException.jnew_1(JR.toString(stringBuffer)))
        }
        JR.send(this, "jm_ensureCapacity_1", JR.i32(this$currentIndex + 1))
        System.jm_arraycopy_5(this$objectArray, index, this$objectArray, JR.i32(index + 1), JR.i32(this$currentIndex - index))
        JR.aset(this$objectArray, index, element)
        this$currentIndex <- JR.i32(this$currentIndex + 1)
}
JR.defineMethod(BasicArrayList.jclass, "jm_addAt_2", BasicArrayList.jvm_addAt_2)

BasicArrayList.jvm_add_1 <- function(this, anyType) {
        JR.send(this, "jm_ensureCapacity_1", JR.i32(this$currentIndex + 1))
        JR.aset(this$objectArray, { jvalue <- this$currentIndex; this$currentIndex <- JR.i32(jvalue + 1); jvalue }, anyType)
        return(TRUE)
}
JR.defineMethod(BasicArrayList.jclass, "jm_add_1", BasicArrayList.jvm_add_1)

BasicArrayList.jvm_removeAt_1 <- function(this, index) {
        if (index >= this$currentIndex) {
            stringBuffer <- StringMaker.jnew_0()
            JR.send(stringBuffer, "jm_append_1", JR.get(CommonLabels.jm_getInstance_0(), "INDEX_LABEL"))
            JR.send(stringBuffer, "jm_appendint_1", index)
            JR.send(stringBuffer, "jm_append_1", BasicArrayList.jstatic_SIZE())
            JR.send(stringBuffer, "jm_appendint_1", this$currentIndex)
            JR.throw(IndexOutOfBoundsException.jnew_1(JR.toString(stringBuffer)))
        }
        oldValue <- JR.aget(this$objectArray, index)
        numMoved <- JR.i32(JR.i32(this$currentIndex - index) - 1)
        if (numMoved > 0) {
            System.jm_arraycopy_5(this$objectArray, JR.i32(index + 1), this$objectArray, index, numMoved)
        }
        JR.aset(this$objectArray, { jvalue <- JR.i32(this$currentIndex - 1); this$currentIndex <- jvalue; jvalue }, NULL)
        return(oldValue)
}
JR.defineMethod(BasicArrayList.jclass, "jm_removeAt_1", BasicArrayList.jvm_removeAt_1)

BasicArrayList.jvm_remove_1 <- function(this, anyType) {
        if (is.null(anyType)) {
            {
                index <- 0
                while (index < this$currentIndex) {
                if (is.null(JR.aget(this$objectArray, index))) {
                    numMoved <- JR.i32(JR.i32(this$currentIndex - index) - 1)
                    if (numMoved > 0) {
                        System.jm_arraycopy_5(this$objectArray, JR.i32(index + 1), this$objectArray, index, numMoved)
                    }
                    JR.aset(this$objectArray, { jvalue <- JR.i32(this$currentIndex - 1); this$currentIndex <- jvalue; jvalue }, NULL)
                    return(TRUE)
                }
                    index <- JR.i32(index + 1)
                }
            }
        } else {
            {
                index <- 0
                while (index < this$currentIndex) {
                if (JR.same(anyType, JR.aget(this$objectArray, index)) || JR.equals(anyType, JR.aget(this$objectArray, index))) {
                    numMoved <- JR.i32(JR.i32(this$currentIndex - index) - 1)
                    if (numMoved > 0) {
                        System.jm_arraycopy_5(this$objectArray, JR.i32(index + 1), this$objectArray, index, numMoved)
                    }
                    JR.aset(this$objectArray, { jvalue <- JR.i32(this$currentIndex - 1); this$currentIndex <- jvalue; jvalue }, NULL)
                    return(TRUE)
                }
                    index <- JR.i32(index + 1)
                }
            }
        }
        return(FALSE)
}
JR.defineMethod(BasicArrayList.jclass, "jm_remove_1", BasicArrayList.jvm_remove_1)

BasicArrayList.jvm_removeAll2_1 <- function(this, list) {
        result <- TRUE
        size <- JR.send(list, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            if (JR.send(this, "jm_remove_1", JR.send(list, "jm_get_1", index))) {
                invisible(NULL)
            } else {
                result <- FALSE
            }
                index <- JR.i32(index + 1)
            }
        }
        return(result)
}
JR.defineMethod(BasicArrayList.jclass, "jm_removeAll2_1", BasicArrayList.jvm_removeAll2_1)

BasicArrayList.jvm_addAll2_1 <- function(this, list) {
        JR.send(this, "jm_ensureCapacity_1", JR.i32(this$currentIndex + JR.get(list, "currentIndex")))
        listSize <- JR.get(list, "currentIndex")
        {
            index <- 0
            while (index < listSize) {
            JR.aset(this$objectArray, { jvalue <- this$currentIndex; this$currentIndex <- JR.i32(jvalue + 1); jvalue }, JR.aget(JR.get(list, "objectArray"), index))
                index <- JR.i32(index + 1)
            }
        }
        return(TRUE)
}
JR.defineMethod(BasicArrayList.jclass, "jm_addAll2_1", BasicArrayList.jvm_addAll2_1)

BasicArrayList.jvm_addAllList_1 <- function(this, list) {
        newObjectArray <- JR.send(list, "jm_toArray_0")
        return(JR.send(this, "jm_addAll_1", newObjectArray))
}
JR.defineMethod(BasicArrayList.jclass, "jm_addAllList_1", BasicArrayList.jvm_addAllList_1)

BasicArrayList.jvm_addAll_1 <- function(this, newObjectArray) {
        numSize <- JR.alength(newObjectArray)
        JR.send(this, "jm_ensureCapacity_1", JR.i32(this$currentIndex + numSize))
        System.jm_arraycopy_5(newObjectArray, 0, this$objectArray, this$currentIndex, numSize)
        this$currentIndex <- JR.i32(this$currentIndex + (numSize))
        return(numSize != 0)
}
JR.defineMethod(BasicArrayList.jclass, "jm_addAll_1", BasicArrayList.jvm_addAll_1)

BasicArrayList.jvm_ensureCapacity_1 <- function(this, minSize) {
        oldCapacity <- JR.alength(this$objectArray)
        if (minSize > oldCapacity) {
            newCapacity <- JR.i32((JR.shr((JR.imul(oldCapacity, 3)), 1)) + 1)
            if (newCapacity < minSize) {
                newCapacity <- minSize
            }
            this$objectArray <- JR.send(this$arrayUtil, "jm_copyOf_2", this$objectArray, newCapacity)
        }
}
JR.defineMethod(BasicArrayList.jclass, "jm_ensureCapacity_1", BasicArrayList.jvm_ensureCapacity_1)

BasicArrayList.jvm_trimToSize_0 <- function(this) {
        oldCapacity <- JR.alength(this$objectArray)
        if (this$currentIndex < oldCapacity) {
            this$objectArray <- JR.send(this$arrayUtil, "jm_copyOf_2", this$objectArray, this$currentIndex)
        }
}
JR.defineMethod(BasicArrayList.jclass, "jm_trimToSize_0", BasicArrayList.jvm_trimToSize_0)

BasicArrayList.jvm_indexOf_1 <- function(this, anyType) {
        if (is.null(anyType)) {
            {
                i <- 0
                while (i < this$currentIndex) {
                if (is.null(JR.aget(this$objectArray, i))) {
                    return(i)
                }
                    i <- JR.i32(i + 1)
                }
            }
        } else {
            {
                i <- 0
                while (i < this$currentIndex) {
                if (JR.equals(anyType, JR.aget(this$objectArray, i))) {
                    return(i)
                }
                    i <- JR.i32(i + 1)
                }
            }
        }
        return(JR.i32(-1))
}
JR.defineMethod(BasicArrayList.jclass, "jm_indexOf_1", BasicArrayList.jvm_indexOf_1)

BasicArrayList.jvm_lastIndexOf_1 <- function(this, anyType) {
        if (is.null(anyType)) {
            {
                i <- JR.i32(this$currentIndex - 1)
                while (i >= 0) {
                if (is.null(JR.aget(this$objectArray, i))) {
                    return(i)
                }
                    i <- JR.i32(i - 1)
                }
            }
        } else {
            {
                i <- JR.i32(this$currentIndex - 1)
                while (i >= 0) {
                if (JR.equals(anyType, JR.aget(this$objectArray, i))) {
                    return(i)
                }
                    i <- JR.i32(i - 1)
                }
            }
        }
        return(JR.i32(-1))
}
JR.defineMethod(BasicArrayList.jclass, "jm_lastIndexOf_1", BasicArrayList.jvm_lastIndexOf_1)

BasicArrayList.jvm_get_1 <- function(this, index) {
        if (index >= this$currentIndex) {
            stringBuffer <- StringMaker.jnew_0()
            JR.send(stringBuffer, "jm_append_1", JR.get(CommonLabels.jm_getInstance_0(), "INDEX_LABEL"))
            JR.send(stringBuffer, "jm_appendint_1", index)
            JR.send(stringBuffer, "jm_append_1", BasicArrayList.jstatic_SIZE())
            JR.send(stringBuffer, "jm_appendint_1", this$currentIndex)
            JR.throw(IndexOutOfBoundsException.jnew_1(JR.toString(stringBuffer)))
        }
        return(JR.aget(this$objectArray, index))
}
JR.defineMethod(BasicArrayList.jclass, "jm_get_1", BasicArrayList.jvm_get_1)

BasicArrayList.jvm_set_2 <- function(this, index, element) {
        if (index >= this$currentIndex) {
            stringBuffer <- StringMaker.jnew_0()
            JR.send(stringBuffer, "jm_append_1", JR.get(CommonLabels.jm_getInstance_0(), "INDEX_LABEL"))
            JR.send(stringBuffer, "jm_appendint_1", index)
            JR.send(stringBuffer, "jm_append_1", BasicArrayList.jstatic_SIZE())
            JR.send(stringBuffer, "jm_appendint_1", this$currentIndex)
            JR.throw(IndexOutOfBoundsException.jnew_1(JR.toString(stringBuffer)))
        }
        oldValue <- JR.aget(this$objectArray, index)
        JR.aset(this$objectArray, index, element)
        return(oldValue)
}
JR.defineMethod(BasicArrayList.jclass, "jm_set_2", BasicArrayList.jvm_set_2)

BasicArrayList.jvm_clear_0 <- function(this) {
        {
            i <- 0
            while (i < this$currentIndex) {
            JR.aset(this$objectArray, i, NULL)
                i <- JR.i32(i + 1)
            }
        }
        this$currentIndex <- 0
}
JR.defineMethod(BasicArrayList.jclass, "jm_clear_0", BasicArrayList.jvm_clear_0)

BasicArrayList.jvm_size_0 <- function(this) {
        return(this$currentIndex)
}
JR.defineMethod(BasicArrayList.jclass, "jm_size_0", BasicArrayList.jvm_size_0)

BasicArrayList.jvm_isEmpty_0 <- function(this) {
        return(this$currentIndex == 0)
}
JR.defineMethod(BasicArrayList.jclass, "jm_isEmpty_0", BasicArrayList.jvm_isEmpty_0)

BasicArrayList.jvm_contains_1 <- function(this, anyType) {
        return(JR.send(this, "jm_indexOf_1", anyType) >= 0)
}
JR.defineMethod(BasicArrayList.jclass, "jm_contains_1", BasicArrayList.jvm_contains_1)

BasicArrayList.jvm_toArray_0 <- function(this) {
        return(JR.send(this$arrayUtil, "jm_copyOf_2", this$objectArray, this$currentIndex))
}
JR.defineMethod(BasicArrayList.jclass, "jm_toArray_0", BasicArrayList.jvm_toArray_0)

BasicArrayList.jvm_toArrayType_1 <- function(this, objectArray) {
        if (JR.alength(objectArray) < this$currentIndex) {
            return(JR.send(this$arrayUtil, "jm_copyOfType_3", this$objectArray, this$currentIndex, JR.className(objectArray)))
        }
        System.jm_arraycopy_5(this$objectArray, 0, objectArray, 0, this$currentIndex)
        if (JR.alength(objectArray) > this$currentIndex) {
            JR.aset(objectArray, this$currentIndex, NULL)
        }
        return(objectArray)
}
JR.defineMethod(BasicArrayList.jclass, "jm_toArrayType_1", BasicArrayList.jvm_toArrayType_1)

BasicArrayList.jvm_clone_0 <- function(this) {
        size <- JR.send(this, "jm_size_0")
        list <- BasicArrayListS.jnew_1(size)
        anyType <- NULL
        {
            index <- 0
            while (index < size) {
            anyType <- JR.aget(this$objectArray, index)
            JR.send(list, "jm_add_1", anyType)
                index <- JR.i32(index + 1)
            }
        }
        return(list)
}
JR.defineMethod(BasicArrayList.jclass, "jm_clone_0", BasicArrayList.jvm_clone_0)

BasicArrayList.jvm_toString_0 <- function(this) {
        COMMA_SEP <- JR.get(CommonSeps.jm_getInstance_0(), "COMMA_SEP")
        stringBuffer <- StringMaker.jnew_0()
        {
            index <- 0
            while (index < this$currentIndex) {
            JR.send(stringBuffer, "jm_append_1", JR.toString(JR.aget(this$objectArray, index)))
            JR.send(stringBuffer, "jm_append_1", COMMA_SEP)
                index <- JR.i32(index + 1)
            }
        }
        return(JR.toString(stringBuffer))
}
JR.defineMethod(BasicArrayList.jclass, "jm_toString_0", BasicArrayList.jvm_toString_0)



