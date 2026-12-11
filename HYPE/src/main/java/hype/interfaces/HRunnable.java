package hype.interfaces;

/**
 * The blueprint every behavior follows.
 *
 * `run()` moves the behavior on by one frame. A sketch calls it once a
 * frame and then reads the result:
 *
 *     oscR.run();
 *     d1.rotation( oscR.cur() ).draw(this.g);
 *
 * What there is to read depends on the kind of behavior:
 *
 * - values (HOscillator, HNoiseLoop, HTween, HColorLightness, HProximity):
 *   `cur()`, see HValue. HRotate reads with `cur()`, `curX()`, `curY()`, `curZ()`.
 * - positions (HOrbiter3D, HOrbiter, HFollow, HVelocity): `x()`, `y()`,
 *   `z()`, see HPosition.
 * - crowds (HSwarm, HAttractor, HParticles, HMagneticField): the objects
 *   handed over with `addTarget()` are moved; read them.
 * - triggers (HTimer, HRandomTrigger): `fired()`.
 */
public interface HRunnable {
	/** Moves the behavior on by one frame. */
	public void run();
}
