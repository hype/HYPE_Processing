/*
 * HGroupColorPool - class for HYPE by GD / @Garth_D
 *
 * HYPE_Processing
 * http://www.hypeframework.org/ & https://github.com/hype/HYPE_Processing
 *
 * Copyright (c) 2013-2016 Joshua Davis
 *
 * Distributed under the BSD License. See LICENSE.txt for details.
 *
 * All rights reserved.
 */

package hype.extended.colorist;

import hype.H;
import hype.HWarnings;

import java.util.ArrayList;

/**
 * A list of HColorPools, for trying different color schemes in one sketch
 * without restarting it.
 *
 * This is not a colorist itself. Ask it for a pool, then ask the pool for
 * colors:
 *
 *     colors = group.getNextColorPool();
 *     d.fill( colors.getColor() );
 *
 * An empty group hands back a pool holding one fully transparent color.
 */
public class HGroupColorPool {
	private int currentIndex = -1;
	private ArrayList<HColorPool> colorGroupList;
	private boolean warned;

	// CONSTRUCTORS //

	public HGroupColorPool(HColorPool... colors) {
		colorGroupList = new ArrayList<HColorPool>();
		for (int i=0; i<colors.length; ++i)
			add(colors[i]);
	}

	// GROUP SETTINGS //

	public HGroupColorPool add(HColorPool clrPool) {
		colorGroupList.add(clrPool);
		return this;
	}

	public int size() {
		return colorGroupList.size();
	}

	/**
	 * Sets which pool is the current one. An index past the end goes to the
	 * first pool, an index below 0 goes to the last.
	 */
	public HGroupColorPool currentIndex(int i) {
		setIndex(i);
		return this;
	}

	/** Returns the index of the current pool, or -1 before any pool was asked for. */
	public int currentIndex() {
		return currentIndex;
	}

	// POOLS //

	/** Returns the current pool; before any pool was asked for, the first one. */
	public HColorPool currentPool() {
		if (size() <= 0) return placeholder();
		return colorGroupList.get( setIndex(currentIndex < 0 ? 0 : currentIndex) );
	}

	/** Moves on to the next pool and returns it. After the last comes the first. */
	public HColorPool getNextColorPool() {
		if (size() <= 0) return placeholder();
		return colorGroupList.get( setIndex(currentIndex+1) );
	}

	/** Moves back to the previous pool and returns it. Before the first comes the last. */
	public HColorPool getPrevColorPool() {
		if (size() <= 0) return placeholder();
		return colorGroupList.get( setIndex(currentIndex-1) );
	}

	/** Picks a pool at random, makes it the current one and returns it. */
	public HColorPool getRandomColorPool() {
		if (size() <= 0) return placeholder();
		int rndIndex = (int) Math.floor(H.app().random(size()));
		return colorGroupList.get( setIndex(rndIndex) );
	}

	/** Makes the pool at `index` the current one and returns it. */
	public HColorPool getColorPool(int index) {
		if (size() <= 0) return placeholder();
		return colorGroupList.get( setIndex(index) );
	}

	// HELPERS //

	// keeps the index inside the list
	private int setIndex(int i) {
		if (i >= size()) {
			currentIndex = 0;
		} else if (i < 0) {
			currentIndex = size()-1;
		} else {
			currentIndex = i;
		}
		return currentIndex;
	}

	// what an empty group hands back
	private HColorPool placeholder() {
		if (!warned && H.app() != null) {
			warned = true;
			HWarnings.warn("Empty Color Group", "HGroupColorPool",
				"This group has no color pools, so it returns a pool with one fully transparent color. Add pools with add() or in the constructor.");
		}
		return new HColorPool().add(0);
	}
}
