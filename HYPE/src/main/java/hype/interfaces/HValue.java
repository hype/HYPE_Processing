package hype.interfaces;

/**
 * A behavior that works out one to three numbers.
 *
 * Read them after `run()`. A behavior with a single value returns it from
 * all four methods.
 */
public interface HValue {
	/** The current value. Same as `cur1()`. */
	public float cur();

	/** The first value. */
	public float cur1();

	/** The second value, when the range was given two or three values. */
	public float cur2();

	/** The third value, when the range was given three values. */
	public float cur3();
}
