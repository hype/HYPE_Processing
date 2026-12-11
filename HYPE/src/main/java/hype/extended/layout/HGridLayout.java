package hype.extended.layout;

import hype.HDrawable;
import hype.interfaces.HLayout;

import processing.core.PVector;

public class HGridLayout implements HLayout {
	private int currentIndex, numCols, numRows;
	private float startX, startY, startZ;
	private float spacingX, spacingY, spacingZ;

	// CONSTRUCTORS //

	public HGridLayout() {
		numCols = 16;
		numRows = 0;
		spacingX = 16;
		spacingY = 16;
		spacingZ = 16;
	}

	public HGridLayout(int numOfColumns) {
		this();
		cols(numOfColumns);
	}

	public HGridLayout(int numOfColumns, int numOfRows) {
		this();
		cols(numOfColumns);
		rows(numOfRows);
	}

	// INDEX //

	@Override
	public HGridLayout currentIndex(int i) {
		currentIndex = i;
		return this;
	}

	@Override
	public int currentIndex() {
		return currentIndex;
	}

	@Override
	public HGridLayout resetIndex() {
		currentIndex = 0;
		return this;
	}

	// START LOCATION //

	@Override
	public HGridLayout startX(float x) {
		startX = x;
		return this;
	}

	@Override
	public float startX() {
		return startX;
	}

	@Override
	public HGridLayout startY(float y) {
		startY = y;
		return this;
	}

	@Override
	public float startY() {
		return startY;
	}

	@Override
	public HGridLayout startZ(float z) {
		startZ = z;
		return this;
	}

	@Override
	public float startZ() {
		return startZ;
	}

	@Override
	public HGridLayout startLoc(float x, float y) {
		startX = x;
		startY = y;
		startZ = 0;
		return this;
	}

	@Override
	public HGridLayout startLoc(float x, float y, float z) {
		startX = x;
		startY = y;
		startZ = z;
		return this;
	}

	@Override
	public PVector startLoc() {
		return new PVector(startX, startY, startZ);
	}

	// GRID SETTINGS //

	/**
	 * Sets the number of columns. Anything below 1 is treated as 1.
	 */
	public HGridLayout cols(int numOfColumns) {
		numCols = (numOfColumns < 1) ? 1 : numOfColumns;
		return this;
	}

	public int cols() {
		return numCols;
	}

	/**
	 * Sets the number of rows. With 0 rows (the default) the grid is flat and
	 * keeps adding rows forever. With 1 or more rows, every `cols * rows`
	 * points start a new layer, `spacingZ` further along the z axis.
	 */
	public HGridLayout rows(int numOfRows) {
		numRows = numOfRows;
		return this;
	}

	public int rows() {
		return numRows;
	}

	/**
	 * Sets the x and y spacing. The z spacing is left as it was.
	 */
	public HGridLayout spacing(float xSpacing, float ySpacing) {
		spacingX = xSpacing;
		spacingY = ySpacing;
		return this;
	}

	public HGridLayout spacing(float xSpacing, float ySpacing, float zSpacing) {
		spacingX = xSpacing;
		spacingY = ySpacing;
		spacingZ = zSpacing;
		return this;
	}

	public PVector spacing() {
		return new PVector(spacingX, spacingY, spacingZ);
	}

	public HGridLayout spacingX(float xSpacing) {
		spacingX = xSpacing;
		return this;
	}

	public float spacingX() {
		return spacingX;
	}

	public HGridLayout spacingY(float ySpacing) {
		spacingY = ySpacing;
		return this;
	}

	public float spacingY() {
		return spacingY;
	}

	public HGridLayout spacingZ(float zSpacing) {
		spacingZ = zSpacing;
		return this;
	}

	public float spacingZ() {
		return spacingZ;
	}

	// POINTS //

	@Override
	public PVector getNextPoint() {
		int layer = 0;
		int row = currentIndex / numCols;
		int col = currentIndex % numCols;

		if (numRows > 0) {
			layer = currentIndex / (numCols * numRows);
			row -= layer * numRows;
		}

		++currentIndex;

		return new PVector(
			col * spacingX + startX,
			row * spacingY + startY,
			layer * spacingZ + startZ
		);
	}

	@Override
	public boolean hasPoint() {
		return true;
	}

	// EXTRAS //

	@Override
	public float getRotation() {
		return 0;
	}

	@Override
	public float getRotationX() {
		return 0;
	}

	@Override
	public float getRotationY() {
		return 0;
	}

	@Override
	public float getScale() {
		return 1;
	}

	@Override
	public float getSize() {
		return 0;
	}

	// POOL PATTERN //

	@Override
	public void applyTo(HDrawable target) {
		target.loc(getNextPoint());
	}
}
