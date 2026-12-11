package hype.extended.colorist;

import hype.H;
import hype.HDrawable;
import hype.interfaces.HColorist;
import hype.interfaces.HImageHolder;

import processing.core.PImage;
import processing.core.PVector;

/**
 * Takes its colors from the pixels of an image: an object at x, y gets the
 * color of the pixel at x, y.
 *
 * To read a single color from an image that is also drawn on the stage,
 * `HImage.getColor(x, y)` does the same job without a colorist.
 */
public class HPixelColorist implements HColorist, HImageHolder {
	private PImage source;   // the image as it was given / never changed
	private PImage img;      // the image the colors are read from / a resized copy when a size is set
	private boolean prepared;
	private boolean fillFlag, strokeFlag;
	private float offsetX, offsetY;
	private int imgWidth, imgHeight;
	private boolean autoSize;

	// CONSTRUCTORS //

	public HPixelColorist() {
		fillAndStroke();
	}

	/**
	 * @param imgArg A PImage, an HImage (or anything else that holds an
	 *               image), or the file name of an image.
	 */
	public HPixelColorist(Object imgArg) {
		this();
		image(imgArg);
	}

	// WHAT TO COLOR //

	@Override
	public HPixelColorist fillOnly() {
		fillFlag = true;
		strokeFlag = false;
		return this;
	}

	@Override
	public HPixelColorist strokeOnly() {
		fillFlag = false;
		strokeFlag = true;
		return this;
	}

	@Override
	public HPixelColorist fillAndStroke() {
		fillFlag = strokeFlag = true;
		return this;
	}

	@Override
	public boolean appliesFill() {
		return fillFlag;
	}

	@Override
	public boolean appliesStroke() {
		return strokeFlag;
	}

	// THE IMAGE //

	@Override
	public HPixelColorist image(Object imgArg) {
		source = H.getImage(imgArg);
		prepared = false;
		return this;
	}

	/**
	 * Returns the image the colors are read from. When a size is set this
	 * is a resized copy, not the image that was given.
	 */
	@Override
	public PImage image() {
		prepare();
		return img;
	}

	/** @deprecated use image(imgArg) */
	public HPixelColorist setImage(Object imgArg) {
		return image(imgArg);
	}

	/** @deprecated use image() */
	public PImage getImage() {
		return image();
	}

	// WHERE THE IMAGE SITS //

	/**
	 * Moves the image, as if its top left corner sat at `x`, `y` on the
	 * stage instead of at 0, 0.
	 */
	public HPixelColorist loc(float x, float y) {
		offsetX = x;
		offsetY = y;
		return this;
	}

	public PVector loc() {
		return new PVector(offsetX, offsetY);
	}

	public HPixelColorist offsetX(float x) {
		offsetX = x;
		return this;
	}

	public float offsetX() {
		return offsetX;
	}

	public HPixelColorist offsetY(float y) {
		offsetY = y;
		return this;
	}

	public float offsetY() {
		return offsetY;
	}

	// HOW BIG THE IMAGE IS //
	//
	// With no size set, the image is used at its own size. Setting a size
	// stretches a copy of the image; the image you passed in is not changed.

	/**
	 * Stretches the image to the size of the stage. The stage size is read
	 * the first time a color is asked for.
	 */
	public HPixelColorist autoSize() {
		autoSize = true;
		prepared = false;
		return this;
	}

	/** Stretches the image to the given size, and turns `autoSize()` off. */
	public HPixelColorist size(int w, int h) {
		autoSize = false;
		imgWidth = Math.abs(w);
		imgHeight = Math.abs(h);
		prepared = false;
		return this;
	}

	public PVector size() {
		return new PVector(width(), height());
	}

	/** The image is only stretched once both a width and a height are set. */
	public HPixelColorist width(int w) {
		autoSize = false;
		imgWidth = Math.abs(w);
		prepared = false;
		return this;
	}

	public int width() {
		return autoSize ? H.app().width : imgWidth;
	}

	public HPixelColorist height(int h) {
		autoSize = false;
		imgHeight = Math.abs(h);
		prepared = false;
		return this;
	}

	public int height() {
		return autoSize ? H.app().height : imgHeight;
	}

	// COLORS //

	/**
	 * Returns the color of the pixel at `x`, `y`.
	 *
	 * A position outside the image returns 0, which is fully transparent.
	 * Negative positions are made positive first, so they read the image
	 * mirrored instead of returning 0.
	 */
	public int getColor(float x, float y) {
		prepare();
		x = Math.abs(x);
		y = Math.abs(y);
		return (img == null) ? 0 : img.get(Math.round(x + -offsetX), Math.round(y + -offsetY));
	}

	/** Returns the color of the pixel at `x`, `y`; baseColor is not used. */
	@Override
	public int getColor(float x, float y, int baseColor) {
		return getColor(x, y);
	}

	// APPLY //

	/**
	 * Colors the drawable from the pixel at its location. The fill keeps the
	 * drawable's alpha; the stroke takes the pixel's color as it is. A
	 * drawable outside the image is left untouched.
	 */
	@Override
	public HDrawable applyColor(HDrawable drawable) {
		int clr = getColor(drawable.x(), drawable.y());

		if (clr == 0) {
			return drawable;
		}

		if (fillFlag)
			drawable.fill(clr, drawable.alpha());
		if (strokeFlag)
			drawable.stroke(clr);
		return drawable;
	}

	// COPY //

	@Override
	public HPixelColorist createCopy() {
		HPixelColorist copy = new HPixelColorist();
		copy.source = source;
		copy.fillFlag = fillFlag;
		copy.strokeFlag = strokeFlag;
		copy.offsetX = offsetX;
		copy.offsetY = offsetY;
		copy.imgWidth = imgWidth;
		copy.imgHeight = imgHeight;
		copy.autoSize = autoSize;
		return copy;
	}

	// HELPERS //

	// works out the image to read from / done once, the first time it is needed
	private void prepare() {
		if (prepared) return;

		int w = width();
		int h = height();

		if (source != null && w != 0 && h != 0) {
			img = source.copy();
			img.resize(w, h);
		} else {
			img = source;
		}
		prepared = true;
	}
}
