package hype.interfaces;

import hype.HDrawable;

/**
 * The blueprint every colorist follows.
 *
 * A colorist answers one question: what color belongs here? A sketch can ask
 * for the color and use it itself, or hand the colorist a drawable:
 *
 *     d.fill( colors.getColor(d.x(), d.y(), d.fill()) );
 *     colors.applyColor(d);
 *
 * Writing a new colorist: implement every method below, return your own
 * class from the chainable methods, apply fill and stroke by default, never
 * touch `H.app()` in a constructor, and keep the file in this order: fields,
 * constructors, fill/stroke methods, your own settings, `getColor` methods,
 * `applyColor()`, `createCopy()`.
 */
public interface HColorist {

	// WHAT TO COLOR //

	/**
	 * Makes `applyColor()` change the fill and leave the stroke alone.
	 *
	 * @chainable
	 */
	public HColorist fillOnly();

	/**
	 * Makes `applyColor()` change the stroke and leave the fill alone.
	 *
	 * @chainable
	 */
	public HColorist strokeOnly();

	/**
	 * Makes `applyColor()` change both. This is the default.
	 *
	 * @chainable
	 */
	public HColorist fillAndStroke();

	public boolean appliesFill();

	public boolean appliesStroke();

	// COLORS //

	/**
	 * Returns the color for an object at `x`, `y` whose color is currently
	 * `baseColor`. Each colorist uses the parts it needs: a color pool uses
	 * none of them, a pixel colorist uses the position, a color transform
	 * uses the color, a color field uses all three.
	 *
	 * Asking for a color never changes the colorist.
	 */
	public int getColor(float x, float y, int baseColor);

	// APPLY //

	/**
	 * Colors the given drawable, using its location and its current fill and
	 * stroke, and returns it.
	 */
	public HDrawable applyColor(HDrawable drawable);

	// COPY //

	/** Returns a new colorist with the same settings. */
	public HColorist createCopy();
}
