package com.reandroid.dex.data;

import com.reandroid.arsc.base.Block;
import com.reandroid.arsc.base.Creator;
import com.reandroid.arsc.item.IntegerReference;

/* loaded from: classes2.dex */
public class FieldDefArray extends DefArray<FieldDef> {
    private static final Creator<FieldDef> CREATOR = new Creator() { // from class: com.reandroid.dex.data.FieldDefArray$$ExternalSyntheticLambda0
        @Override // com.reandroid.arsc.base.Creator, com.reandroid.arsc.base.BlockCreator
        public final Block newInstance() {
            return new FieldDef();
        }
    };

    public FieldDefArray(IntegerReference integerReference) {
        super(integerReference, CREATOR);
    }

    @Override // com.reandroid.dex.data.DefArray
    void sortAnnotations() {
        AnnotationsDirectory annotationsDirectory = getAnnotationsDirectory();
        if (annotationsDirectory != null) {
            annotationsDirectory.sortFields();
        }
    }
}
