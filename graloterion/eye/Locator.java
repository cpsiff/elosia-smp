package smp.elosia;
import smp.Portals;


import net.minecraft.core.BlockPos;
import net.minecraft.core.HolderSet;
import net.minecraft.server.level.ServerLevel;
import net.minecraft.world.level.Level;
import net.minecraft.world.level.chunk.ChunkGenerator;
import net.minecraft.world.level.levelgen.structure.BuiltinStructures;
import net.minecraft.world.level.levelgen.structure.Structure;
import com.mojang.datafixers.util.Pair;
import org.spongepowered.asm.mixin.Mixin;
import org.spongepowered.asm.mixin.injection.*;
import org.spongepowered.asm.mixin.injection.callback.CallbackInfoReturnable;

// Mojang names, pinned to Minecraft Java 26.4.1.
// Both Eye of Ender and /locate use ChunkGenerator.findNearestMapStructure.
@Mixin(value=ChunkGenerator.class,remap=false)
abstract class Locator {
    @Inject(method="findNearestMapStructure",at=@At("HEAD"),cancellable=true,remap=false)
    private void elosia$locate(ServerLevel world, HolderSet<Structure> targets, BlockPos origin,
            int radius, boolean unexplored, CallbackInfoReturnable<Pair<?,?>> result) {
        if (unexplored || world.dimension()!=Level.OVERWORLD) return;
        var entries=targets.iterator();
        if (!entries.hasNext()) return;
        var entry=entries.next();
        if (entries.hasNext() || !entry.is(BuiltinStructures.STRONGHOLD)) return;
        BlockPos best=null;
        double distance=Double.POSITIVE_INFINITY;
        for (var point:Portals.POINTS) {
            double x=point.getX()-origin.getX();
            double z=point.getZ()-origin.getZ();
            if (x*x+z*z<distance) {
                best=point;
                distance=x*x+z*z;
            }
        }
        if (best!=null) result.setReturnValue(Pair.of(best,entry));
    }
}


