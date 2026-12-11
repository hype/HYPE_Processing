import hype.*;
import hype.extended.colorist.HColorPool;
import hype.extended.layout.HGridLayout;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

int         gridCols = 126;
int         gridRows = 126;
int         gridSpacing = 7;
int         gridStart = (stageW - (gridSpacing * gridCols))/2;
int         numAssets = gridCols * gridRows;
HRect[]     d = new HRect[numAssets];
HGridLayout layout = new HGridLayout().startX(gridStart).startY(gridStart).spacing(gridSpacing, gridSpacing).cols(gridCols);
HColorPool  colors = new HColorPool()
	.add(#FFFFFF, 9)
	.add(#F7F7F7, 9)
	.add(#ECECEC, 9)
	.add(#0095A8, 6)
	.add(#00616F, 6)
	.add(#333333, 6)
	.add(#FF3300)
	.add(#FF6600)
;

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
		PVector pt = layout.getNextPoint();

		d[i] = new HRect(gridSpacing);
		d[i].noStroke().fill( colors.getColor(i*3) ).loc(pt.x, pt.y); // getColor(seed) / the same seed always picks the same color, so this pattern is the same every time the sketch runs
	}
}

void draw() {
	background(clrBg);

	for (int i = 0; i < numAssets; ++i) {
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
