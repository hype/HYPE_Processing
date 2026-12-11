import hype.*;

int     stageW = 900;
int     stageH = 900;
int     w, h;
color   clrBg  = #242424;
String  pathToData = "../data/";

// **************************************************

HCanvas canvas1, canvas2, canvas3, canvas4;

// **************************************************

HRect   d1, d2, d3, d4;

// **************************************************

void settings() {
	size(stageW, stageH, P3D);
	// fullScreen();
}

void setup() {
	H.init(this);                                                             // initialize HYPE library
	background(clrBg);

	w = stageW/2;                                                             // move the origin (0,0) to the center of the stage / x
	h = stageH/2;                                                             // move the origin (0,0) to the center of the stage / y

	d1 = new HRect().rounding(5).size(50).strokeWeight(3).stroke(#FF3300).fill(#0095a8).loc(0, 0).anchorAt(H.CENTER).rotate(45);

	canvas1 = new HCanvas(w, h, P3D).autoClear(true);                         // create an HCanvas object / an advanced PGraphics container
	canvas2 = canvas1.createCopy().background(#00616f);                       // set the background color of the canvas
	// clearDepth(true) = for a canvas that is not cleared / paint every new frame on top of the old ones
	// without it, P3D keeps the strokes of the old frames in front of every new fill

	canvas3 = canvas1.createCopy().autoClear(false).clearDepth(true);         // do not clear the canvas
	canvas4 = canvas1.createCopy().autoClear(false).fade(3).clearDepth(true); // 0 = no fade / 1 = slowest / 10+ = faster / float not supported

	canvas2.loc(w, 0);                                                        // place each canvas in its own quarter of the stage / canvas1 stays at (0,0)
	canvas3.loc(0, h);
	canvas4.loc(w, h);

	canvas1.add(d1);
	canvas2.add(d2 = d1.createCopy());
	canvas3.add(d3 = d1.createCopy());
	canvas4.add(d4 = d1.createCopy());
}

void draw() {
	background(clrBg);

	d1.size( 20+((int)random(5)*20) ).loc( (int)random(w), (int)random(h));   // randomly change the size and location of the d1 HRect
	d2.size( 20+((int)random(5)*20) ).loc( (int)random(w), (int)random(h));
	d3.size( 20+((int)random(5)*20) ).loc( (int)random(w), (int)random(h));
	d4.size( 20+((int)random(5)*20) ).loc( (int)random(w), (int)random(h));

	canvas1.draw(this.g);                                                     // a canvas paints its children into its buffer / then paints the buffer to the stage at its loc()
	canvas2.draw(this.g);
	canvas3.draw(this.g);
	canvas4.draw(this.g);

	visualizeHelper();
}

// **************************************************

void visualizeHelper() {

	// keep track of the FPS in the title bar

	surface.setTitle(
		"FPS: " + (int)frameRate
	);
}
