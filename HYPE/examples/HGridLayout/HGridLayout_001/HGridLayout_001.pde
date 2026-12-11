import hype.*;
import hype.extended.layout.HGridLayout;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

int gridCols = 10;
int gridRows = 10;

int gridSpacingX = 80;
int gridSpacingY = 80;

// int gridStartX = -(gridSpacingX * (gridCols-1))/2;
// int gridStartY = -(gridSpacingY * (gridRows-1))/2;

int gridStartX = 90;
int gridStartY = 90;

int gridMax = gridCols * gridRows;

HRect[] d = new HRect[gridMax];

HGridLayout layout = new HGridLayout().startX(gridStartX).startY(gridStartY).spacing(gridSpacingX, gridSpacingY).cols(gridCols);

// **************************************************

void settings() {
	size(stageW, stageH, P3D);
	// fullScreen();
}

void setup() {
	H.init(this); // initialize HYPE library
	background(clrBg);

	w = stageW/2; // move the origin (0,0) to the center of the stage / x
	h = stageH/2; // move the origin (0,0) to the center of the stage / y

	for (int i = 0; i < gridMax; ++i) {
		PVector pt = layout.getNextPoint();

		d[i] = new HRect(40);
		d[i].noStroke().fill(#ECECEC).anchorAt(H.CENTER);
		d[i].loc(pt.x, pt.y);
	}
}

void draw() {
	background(clrBg);

	for (int i = 0; i < gridMax; ++i) {
		d[i].draw(this.g);
	}

	visualizeHelper();
}

// **************************************************

void visualizeHelper() {

	// visualize the center of the stage

	strokeWeight(1);
	stroke(#666666);
	noFill();
	line(0, h, stageW, h);
	line(w, 0, w, stageH);

	// keep track of the FPS in the title bar

	surface.setTitle(
		"FPS: " + (int)frameRate
		);
}
