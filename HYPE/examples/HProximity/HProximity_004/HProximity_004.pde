import hype.*;
import hype.extended.behavior.HProximity;
import hype.extended.colorist.HColorField;
import hype.extended.layout.HGridLayout;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

int          gridCols = 24;
int          gridRows = 24;

int          gridSpacingX = 36;
int          gridSpacingY = gridSpacingX;

int          gridStartX = -(gridSpacingX * (gridCols-1))/2;
int          gridStartY = -(gridSpacingY * (gridRows-1))/2;

int          gridMax = gridCols * gridRows;

HRect[]      d = new HRect[gridMax];
HProximity[] proximity = new HProximity[gridMax];
HGridLayout  layout = new HGridLayout().startX(gridStartX).startY(gridStartY).spacing(gridSpacingX, gridSpacingY).cols(gridCols);
HColorField  colors = new HColorField(stageW, stageH).addPoint(0, stageH/2, #FF0066, 0.5).addPoint(stageW, stageH/2, #3300FF, 0.5).fillOnly();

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

	for (int i = 0; i < gridMax; ++i) {
		PVector pt = layout.getNextPoint();

		d[i] = new HRect(35);
		d[i].noStroke().fill(#000000).anchorAt(H.CENTER).loc(w-pt.x, h-pt.y);

		colors.applyColor(d[i]);

		proximity[i] = new HProximity().min(7).max(70).spring(0.99).ease(0.1).radius(140);
	}
}

void draw() {
	background(clrBg);

	for (int i = 0; i < gridMax; ++i) {
		proximity[i].run( d[i].x(), d[i].y(), mouseX, mouseY );
		d[i].size( proximity[i].cur() ).anchorAt(H.CENTER).draw(this.g);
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
