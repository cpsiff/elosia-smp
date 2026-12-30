package smp.elosia;
import smp.Portals;


import net.minecraft.*;
import com.mojang.datafixers.util.Pair;
import org.spongepowered.asm.mixin.Mixin;
import org.spongepowered.asm.mixin.injection.*;
import org.spongepowered.asm.mixin.injection.callback.CallbackInfoReturnable;

// Fabric intermediary names, pinned to Minecraft Java 1.21.5.
// Both Eye of Ender and /locate use ChunkGenerator.locateStructure.
@Mixin(value=class_2794.class,remap=false)
abstract class Locator {
    @Inject(method="method_12103",at=@At("HEAD"),cancellable=true,remap=false)
    private void elosia$locate(class_3218 world, class_6885<?> targets, class_2338 origin,
            int radius, boolean unexplored, CallbackInfoReturnable<Pair<?,?>> result) {
        if (unexplored || world.method_27983()!=class_1937.field_25179) return;
        var entries=targets.iterator();
        if (!entries.hasNext()) return;
        class_6880 entry=entries.next();
        if (entries.hasNext() || !entry.method_40225(class_7058.field_37178)) return;
        class_2338 best=null;
        double distance=Double.POSITIVE_INFINITY;
        for (var point:Portals.POINTS) {
            double x=point.method_10263()-origin.method_10263();
            double z=point.method_10260()-origin.method_10260();
            if (x*x+z*z<distance) {
                best=point;
                distance=x*x+z*z;
            }
        }
        if (best!=null) result.setReturnValue(Pair.of(best,entry));
    }
}

