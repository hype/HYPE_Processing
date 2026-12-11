import hype.*;

int    stageW = 900;
int    stageH = 900;
int    w, h;
color  clrBg  = #242424;
String pathToData = "../data/";

// **************************************************

int     numAssets = 8;
HRect[] d = new HRect[numAssets];
HRect   dBorder;
HShape  dArrow;
HText   d1; // the label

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

	// hidden until the first mouse press

	dBorder.visibility(false);
	dArrow.visibility(false);

	d1 = new HText("press the mouse to update the hit area", 22);
	d1.fill(#666666).loc( d[0].x(), stageH-100 );
}

void draw() {
	background(clrBg);

	for (int i = 0; i < numAssets; ++i) {
		// mousePressed is true for as long as a mouse button is held down
		if (mousePressed && d[i].contains(mouseX, mouseY)) {
			dBorder.size( d[i].width()+12, d[i].height()+12 ).loc( d[i].x()-6, d[i].y()-6 );
			dArrow.loc( d[i].x() + (d[i].width()/2), d[i].y()-42 );
		}

		d[i].draw(this.g);
	}

	// a hidden object is still listed here / it draws nothing until it is made visible

	dBorder.draw(this.g);
	dArrow.draw(this.g);
	d1.draw(this.g);

	visualizeHelper();
}

// **************************************************

void mousePressed() {

	// the first press shows the outline and the arrow

	dBorder.visibility(true);
	dArrow.visibility(true);
}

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
