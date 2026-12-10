package kotlin;

import com.reandroid.arsc.value.ResTableEntry;
import com.reandroid.dex.sections.Marker;
import java.lang.annotation.ElementType;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.lang.annotation.Target;
import kotlin.annotation.AnnotationRetention;
import kotlin.annotation.AnnotationTarget;

/* compiled from: EqualityBound.kt */
@Target({ElementType.PARAMETER})
@Metadata(m216d1 = {"\u00002\n\u0002\u0018\u0002\n\u0002\u0010\u001b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\b\u0087\u0002\u0018\u00002\u00020\u0001B\u000e\bF\u0012\n\u0010\u0002\u001a\u0006\u0012\u0002\b\u00030\u0003R\u0017\u0010\u0002\u001a\u0006\u0012\u0002\b\u00030\u0003X\u0086\u0084\b¢\u0006\u0006\u001a\u0004\b\u0002\u0010\u0004Ê\u0001\u0012\b\u0006\u0012\u000e\b\u0007\u0012\n\b\fJ\u0006\b\n0\b8\tÊ\u0001\u000e\b\n\u0012\n\b\u000b\u0012\u0006\b\n0\f8\rÊ\u0001\f\b\u000e\u0012\b\b\u000f\u0012\u0004\b\b(\u0010¨\u0006\u0005"}, m217d2 = {"Lkotlin/EqualityBound;", "", "bound", "Lkotlin/reflect/KClass;", "()Ljava/lang/Class;", "kotlin-stdlib", "Lkotlin/annotation/Target;", "allowedTargets", "Lkotlin/annotation/AnnotationTarget;", "VALUE_PARAMETER", "Lkotlin/annotation/Retention;", ResTableEntry.NAME_value, "Lkotlin/annotation/AnnotationRetention;", "BINARY", "Lkotlin/SinceKotlin;", Marker.VERSION, "2.5"}, m218k = 1, m219mv = {2, 4, 0}, m221xi = 48)
@kotlin.annotation.Target(allowedTargets = {AnnotationTarget.VALUE_PARAMETER})
@Retention(RetentionPolicy.CLASS)
@kotlin.annotation.Retention(AnnotationRetention.BINARY)
/* loaded from: classes2.dex */
public @interface EqualityBound {
    Class<?> bound();
}
