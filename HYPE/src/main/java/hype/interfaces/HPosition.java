package hype.interfaces;

/**
 * A behavior that works out a position.
 *
 * Read it after `run()`:
 *
 *     orb.run();
 *     d1.loc( orb.x(), orb.y(), orb.z() ).draw(this.g);
 */
public interface HPosition {
	public float x();
	public float y();
	public float z();
}
