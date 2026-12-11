import hype.*;
import hype.extended.behavior.HNoiseLoop;
import hype.extended.layout.HGridLayout;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

// GRID / the flat ground the terrain is built on

int          gridCols = 81;                                // how many points across / more than the rows, because the far end of a tilted grid looks much narrower than the near end
int          gridRows = 44;                                // how many points from the horizon to the front
int          gridSpacing = 40;                             // the distance between one point and the next
int          gridStartX = -(gridSpacing * (gridCols-1))/2; // center the grid, left to right
int          gridStartY = -1280;                           // the far edge of the grid / the near edge ends up in front of the viewer
int          numAssets = gridCols * gridRows;
HGridLayout  layout = new HGridLayout().startX(gridStartX).startY(gridStartY).spacing(gridSpacing, gridSpacing).cols(gridCols);

HEllipse[]   d = new HEllipse[numAssets];
PVector[]    pos = new PVector[numAssets];                 // where each point sits on the flat grid
float[]      dHeight = new float[numAssets];               // how far each point is lifted off the ground

// **************************************************

// TERRAIN / one HNoiseLoop for each column of the grid

HNoiseLoop[] noiseLoop = new HNoiseLoop[gridCols];
int          terrainRows = 2000;                           // how many rows of terrain there are before it repeats
float        terrainHeight = 600;                          // the biggest height the noise can give / the mountains reach about three quarters of this
float        terrainScale = 0.08;                          // how far apart in the noise two neighbouring grid points are / smaller = wider, smoother mountains, bigger = sharper, busier ones

// **************************************************

// CAMERA + MOVEMENT

float        tilt = 62;                                    // how far the grid is tilted back / 0 = seen from above, 90 = seen from the side
float        speed = 0.05;                                 // how far we move forward every frame / 1 = one whole row
float        scroll = 0;                                   // how far we are between one row and the next / 0 to 1

// **************************************************

void settings() {
	size(stageW, stageH, P3D);
	// fullScreen();
}

void setup() {
	H.init(this);
	background(clrBg);

	w = stageW/2;
	h = stageH/2;

	for (int i = 0; i < numAssets; ++i) {
		pos[i] = layout.getNextPoint();                    // the layout hands out the grid, left to right, far to near

		d[i] = new HEllipse();
		d[i].noStroke().fill(#CCE70B).anchorAt(H.CENTER).size(4).rotationX(-tilt);
	}

	for (int c = 0; c < gridCols; ++c) {
		noiseLoop[c] = new HNoiseLoop();
		noiseLoop[c].range(0, terrainHeight);
		noiseLoop[c].noiseDetail(terrainScale);
		noiseLoop[c].loopLength(1);                        // loopLength x frameRate = how many steps one full loop takes
		noiseLoop[c].frameRate(terrainRows);               // 1 x terrainRows = one step for each row of terrain
		noiseLoop[c].noiseOffset(100);

		// each column reads its noise around its own ring, one grid step bigger than the ring of the column before
		// the rings sit inside each other and never cross, so the columns always join up into one terrain
		// terrainRows / TWO_PI = the size of ring that is exactly terrainRows grid steps around

		noiseLoop[c].radius( (terrainRows / TWO_PI) + c );
	}

	fillTerrain();
}

void draw() {
	background(clrBg);

	// move forward / when we have moved one whole row, bring in a new row at the horizon

	scroll += speed;

	if (scroll >= 1) {
		scroll -= 1;
		addRow();
	}

	push();
		translate(w, h + 300);
		rotateX( radians(tilt) );                          // tilt the grid back

		float slide = scroll * gridSpacing;                // slide every row towards us by the part of a row we have moved

		// the blue lines / from every point to the point on its right, and to the point in front of it

		strokeWeight(1);
		noFill();

		for (int r = 0; r < gridRows; ++r) {
			stroke(#00616F, 255 * rowFade(r));

			for (int c = 0; c < gridCols; ++c) {
				int i = (r * gridCols) + c;

				if (c < gridCols-1) line(pos[i].x, pos[i].y + slide, dHeight[i], pos[i+1].x, pos[i+1].y + slide, dHeight[i+1]);
				if (r < gridRows-1) line(pos[i].x, pos[i].y + slide, dHeight[i], pos[i+gridCols].x, pos[i+gridCols].y + slide, dHeight[i+gridCols]);
			}
		}

		// the green points

		for (int i = 0; i < numAssets; ++i) {
			d[i].alpha( (int)(255 * rowFade(i / gridCols)) ).loc(pos[i].x, pos[i].y + slide, dHeight[i]).draw(this.g);
		}
	pop();

	visualizeHelper();
}

// **************************************************

float rowFade(int row) {
	// the rows nearest the horizon fade in, so a new row does not pop into view
	// 0 = invisible, 1 = fully visible

	return constrain( (row + scroll) / 6.0, 0, 1 );
}

void addRow() {
	// move every row of heights one row towards us / the nearest row drops off the front

	for (int i = numAssets-1; i >= gridCols; --i) {
		dHeight[i] = dHeight[i - gridCols];
	}

	// make a new row at the horizon / each column asks its own HNoiseLoop for the next height

	for (int c = 0; c < gridCols; ++c) {
		noiseLoop[c].run();

		// every column gets the full height of the terrain / there is no road, so mountains can rise anywhere

		dHeight[c] = noiseLoop[c].cur();
	}
}

void fillTerrain() {

	// fill the whole grid, one row at a time

	for (int r = 0; r < gridRows; ++r) {
		addRow();
	}
}

// **************************************************

void keyPressed() {

	// press the spacebar for a new random terrain

	if (key == ' ') {
		noiseSeed( (long)random(100000) );
		fillTerrain();
	}
}

// **************************************************

void visualizeHelper() {

	// keep track of the FPS in the title bar

	surface.setTitle(
		"FPS: " + (int)frameRate
	);
}
