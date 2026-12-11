import hype.*;
import hype.extended.behavior.HFollow;
import hype.extended.behavior.HRotate;

int    stageW = 900;
int    stageH = 900;
int    w, h;
color  clrBg  = #242424;
String pathToData = "../data/";

// **************************************************

int       numAssets = 8;
HRect[]   d = new HRect[numAssets];
HRect     dBorder;
HShape    dArrow;
HText     d1; // the label

// **************************************************

// CURSOR

int       numArcs  = 3;
HShape[]  dArc     = new HShape[numArcs];
HRotate[] r        = new HRotate[numArcs];
String[]  arcFile  = { "arc2.svg", "arc3.svg", "arc1.svg" };
float[]   arcScale = { 1.4, 0.9, 0.63 };
float[]   arcSpeed = { 2, -3, 4 };
HFollow   follow;

// PROGRESS BAR

HRect     dProgressBorder, dProgressBar;
float     progressMax;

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

	// two rows of four rects / the top row is taller than the bottom row

	for (int i = 0; i < numAssets; ++i) {
		if (i < 4) {
			d[i] = new HRect(167, 308);
			d[i].loc(77 + (i*193), 91);
		} else {
			d[i] = new HRect(167, 167);
			d[i].loc(77 + ((i-4)*193), 491);
		}
		d[i].rounding(11).strokeWeight(2).stroke(#181818).fill(#333333);
	}

	// an outline 6 pixels bigger than a rect on every side / and an arrow that points down at it

	dBorder = new HRect(d[0].width()+12, d[0].height()+12);
	dBorder.rounding(14).strokeWeight(2).stroke(#FF6600).noFill().loc( d[0].x()-6, d[0].y()-6 );

	dArrow = new HShape(pathToData + "arrow.svg");
	dArrow.enableStyle(false).noStroke().fill(#FF3300).anchorAt(H.CENTER).size(56).rotation(90).loc( d[0].x() + (d[0].width()/2), d[0].y()-42 );

	// three arcs that follow the mouse / each one turns at its own speed

	follow = new HFollow().loc(w, h);

	for (int i = 0; i < numArcs; ++i) {
		r[i] = new HRotate().speedZ( arcSpeed[i] );

		dArc[i] = new HShape(pathToData + arcFile[i]);
		dArc[i].scale( arcScale[i] );
	}

	// a progress bar that also follows the mouse / anchor(70, -70) hangs it below the mouse, centered

	dProgressBorder = new HRect(140, 34);
	dProgressBorder.rounding(7).strokeWeight(2).stroke(#0095A8).noFill().anchor(70, -70).visibility(false);

	// the bar is a child of its border / so it moves with the border and is drawn with it

	dProgressBar = new HRect(128, 22);
	progressMax  = dProgressBar.width();
	dProgressBar.rounding(4).stroke(#00616F).fill(#00616F).loc( -dProgressBorder.anchorX()+6, -dProgressBorder.anchorY()+6 ).width(0);
	dProgressBorder.add(dProgressBar);

	d1 = new HText("hold the mouse over a hit area to pick it", 22);
	d1.fill(#666666).loc( d[0].x(), stageH-100 );
}

void draw() {
	background(clrBg);

	// which rect is the mouse over / -1 = none

	int _hit = -1;

	for (int i = 0; i < numAssets; ++i) {
		if (d[i].contains(mouseX, mouseY)) _hit = i;

		d[i].draw(this.g);
	}

	if (_hit == -1) {
		// the mouse is over nothing / hide the bar and empty it
		dProgressBorder.visibility(false);
		dProgressBar.width(0);
	} else {
		dProgressBorder.visibility(true);

		if (dProgressBar.width() < progressMax) {
			// fill the bar a little every frame
			dProgressBar.width( min(dProgressBar.width()+2, progressMax) );
		} else {
			// the bar is full / pick this rect
			dBorder.size( d[_hit].width()+12, d[_hit].height()+12 ).loc( d[_hit].x()-6, d[_hit].y()-6 );
			dArrow.loc( d[_hit].x() + (d[_hit].width()/2), d[_hit].y()-42 );
		}
	}

	dBorder.draw(this.g);
	dArrow.draw(this.g);

	follow.run();

	for (int i = 0; i < numArcs; ++i) {
		r[i].run();
		dArc[i].rotation( r[i].cur() ).loc( follow.x(), follow.y() ).draw(this.g);
	}

	dProgressBorder.loc( follow.x(), follow.y() ).draw(this.g);
	d1.draw(this.g);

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
