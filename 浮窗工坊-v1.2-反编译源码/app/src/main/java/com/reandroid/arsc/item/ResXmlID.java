package com.reandroid.arsc.item;

import com.reandroid.arsc.base.Block;
import com.reandroid.arsc.base.Creator;
import com.reandroid.utils.CompareUtil;
import com.reandroid.utils.HashSetStore;
import com.reandroid.utils.HexUtil;
import java.util.Iterator;

/* loaded from: classes2.dex */
public class ResXmlID extends IntegerItem implements Comparable<ResXmlID> {
    public static final Creator<ResXmlID> CREATOR = new Creator() { // from class: com.reandroid.arsc.item.ResXmlID$$ExternalSyntheticLambda0
        @Override // com.reandroid.arsc.base.Creator, com.reandroid.arsc.base.BlockCreator
        public final Block newInstance() {
            return new ResXmlID();
        }
    };
    private Object mReferencedList;
    private ResXmlString mResXmlString;

    public void addReference(ReferenceItem referenceItem) {
        this.mReferencedList = HashSetStore.add(this.mReferencedList, referenceItem);
    }

    public void removeReference(ReferenceItem referenceItem) {
        this.mReferencedList = HashSetStore.remove(this.mReferencedList, referenceItem);
    }

    public int getReferenceCount() {
        return HashSetStore.size(this.mReferencedList);
    }

    public boolean hasReference() {
        return !HashSetStore.isEmpty(this.mReferencedList);
    }

    public boolean hasReference(Block block) {
        if (block == null) {
            return false;
        }
        Iterator it = HashSetStore.iterator(this.mReferencedList);
        while (it.hasNext()) {
            if (((ReferenceItem) it.next()).getReferredParent(block.getClass()) == block) {
                return true;
            }
        }
        return false;
    }

    public String getName() {
        ResXmlString resXmlString = getResXmlString();
        if (resXmlString == null) {
            return null;
        }
        return resXmlString.getHtml();
    }

    public ResXmlString getResXmlString() {
        ResXmlString resXmlString = this.mResXmlString;
        if (resXmlString == null || resXmlString.getParent() == null) {
            return null;
        }
        return resXmlString;
    }

    void setResXmlStringInternal(ResXmlString resXmlString) {
        this.mResXmlString = resXmlString;
    }

    public boolean isEmpty() {
        return getResXmlString() == null || get() == 0;
    }

    @Override // java.lang.Comparable
    public int compareTo(ResXmlID resXmlID) {
        if (resXmlID == null) {
            return -1;
        }
        if (resXmlID == this) {
            return 0;
        }
        ResXmlString resXmlString = getResXmlString();
        ResXmlString resXmlString2 = resXmlID.getResXmlString();
        int compare = CompareUtil.compare(resXmlString == null, resXmlString2 == null);
        if (compare != 0) {
            return compare;
        }
        if (resXmlString == null || resXmlString2 == null) {
            return 0;
        }
        return CompareUtil.compare(resXmlString.getIndex(), resXmlString2.getIndex());
    }

    @Override // com.reandroid.arsc.item.IntegerItem
    public String toString() {
        StringBuilder sb = new StringBuilder("USED-BY=");
        sb.append(getReferenceCount());
        sb.append('{');
        String name = getName();
        if (name != null) {
            sb.append(name);
        } else {
            sb.append(getIndex());
        }
        sb.append(':');
        sb.append(HexUtil.toHex8(get()));
        sb.append('}');
        return sb.toString();
    }
}
