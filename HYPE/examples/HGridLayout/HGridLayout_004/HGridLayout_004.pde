import hype.*;
import hype.extended.colorist.HColorPool;
import hype.extended.layout.HGridLayout;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

int gridCols = 20;
int gridRows = 20;

int gridSpacingX = 40;
int gridSpacingY = 40;

int gridStartX = -(gridSpacingX * (gridCols-1))/2;
int gridStartY = -(gridSpacingY * (gridRows-1))/2;

int gridMax = gridCols * gridRows;

HRect[] d = new HRect[gridMax];

HGridLayout layout = new HGridLayout().startX(gridStartX).startY(gridStartY).spacing(gridSpacingX, gridSpacingY).cols(gridCols);

// **************************************************

HColorPool colors = new HColorPool()
	.add(#FFFFFF, 9)
	.add(#ECECEC, 9)
	.add(#CCCCCC, 9)
	.add(#333333, 3)
	.add(#0095a8, 2)
	.add(#00616f, 2)
	.add(#FF3300)
	.add(#FF6600)
	;

// **************************************************

void settings() {
	size(stageW, stageH, P3D);
	// fullScreen();
}

void setup() {
	H.init(this);                               // initialize HYPE library
	background(clrBg);

	w = stageW/2;                               // move the origin (0,0) to the center of the stage / x
	h = stageH/2;                               // move the origin (0,0) to the center of the stage / y

	// the rects overlap / this paints each one whole, fill then stroke, in the order they are drawn

	hint(DISABLE_OPTIMIZED_STROKE);

	for (int i = 0; i < gridMax; ++i) {
		PVector pt = layout.getNextPoint();

		d[i] = new HRect();
		d[i].rounding(10).strokeWeight(2).stroke(0, 127).fill(colors.getColor()).anchorAt(H.CENTER).rotation(45);
		d[i].size( 10 + ( (int)random(3)*30) ); // 3 possible random sizes = 10, 40, 70
		d[i].loc(w-pt.x, h-pt.y);
	}

	// shuffle positions

	for (int i = gridMax - 1; i > 0; i--) {
		int _ran = (int)random(i + 1);

		float tmpX = d[i].x();
		float tmpY = d[i].y();

		d[i].loc(d[_ran].x(), d[_ran].y());
		d[_ran].loc(tmpX, tmpY);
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
