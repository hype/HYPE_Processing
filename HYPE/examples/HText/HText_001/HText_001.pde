import hype.*;

int    stageW = 900;
int    stageH = 900;
int    w, h, m;
color  clrBg  = #242424;
String pathToData = "../data/";

// **************************************************

PFont font1, font2, font3, font4;

HText d1, d2, d3;         // ROW 1
HText d4, d5, d6;         // ROW 2
HText d7, d8, d9;         // ROW 3
HText d10, d11, d12, d13; // the labels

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
	m = 140;

	// createFont(file, size) / the size here is the size the font is prepared at

	font1 = createFont(pathToData + "DroidSerifRegular.ttf",    18);
	font2 = createFont(pathToData + "DroidSerifItalic.ttf",     48);
	font3 = createFont(pathToData + "DroidSerifBold.ttf",       48);
	font4 = createFont(pathToData + "DroidSerifBoldItalic.ttf", 48);

	// ************************************************** ROW 1

	// new HText(the text, the size, the font) / an HText takes fill, anchor and loc like any other drawable

	d1 = new HText("T / L", 48, font2);
	d1.fill(#FFFFFF).anchorAt(H.CENTER).loc(m, m);

	d2 = new HText("T / C", 48, font2);
	d2.fill(#FFFFFF).anchorAt(H.CENTER).loc(w, m);

	d3 = new HText("T / R", 48, font2);
	d3.fill(#FFFFFF).anchorAt(H.CENTER).loc(stageW-m, m);

	// ************************************************** ROW 2

	d4 = new HText("C / L", 48, font3);
	d4.fill(#CCCCCC).anchorAt(H.CENTER).loc(m, h);

	d5 = new HText("C / C", 48, font3);
	d5.fill(#CCCCCC).anchorAt(H.CENTER).loc(w, h);

	d6 = new HText("C / R", 48, font3);
	d6.fill(#CCCCCC).anchorAt(H.CENTER).loc(stageW-m, h);

	// ************************************************** ROW 3

	d7 = new HText("B / L", 48, font4);
	d7.fill(#999999).anchorAt(H.CENTER).loc(m, stageH-m);

	d8 = new HText("B / C", 48, font4);
	d8.fill(#999999).anchorAt(H.CENTER).loc(w, stageH-m);

	d9 = new HText("B / R", 48, font4);
	d9.fill(#999999).anchorAt(H.CENTER).loc(stageW-m, stageH-m);

	// ************************************************** LABELS

	// with no anchor set, loc() places the top left corner of the text

	d10 = new HText("working with type / DroidSerif-Regular.ttf / 18pt", 18, font1);
	d10.fill(#0095A8).loc(70, 42);

	d11 = new HText("DroidSerif-Italic.ttf / 48pt", 18, font2);
	d11.fill(#FF3300).loc(70, m+56);

	d12 = new HText("DroidSerif-Bold.ttf / 48pt", 18, font3);
	d12.fill(#FF6600).loc(70, h+56);

	d13 = new HText("DroidSerif-BoldItalic.ttf / 48pt", 18, font4);
	d13.fill(#FF9900).loc(70, stageH-m+56);

	// nothing moves, so draw() only has to run once
	noLoop();
}

void draw() {
	background(clrBg);

	d1.draw(this.g); // object.draw(where to draw) / this.g = processing stage
	d2.draw(this.g);
	d3.draw(this.g);

	d4.draw(this.g);
	d5.draw(this.g);
	d6.draw(this.g);

	d7.draw(this.g);
	d8.draw(this.g);
	d9.draw(this.g);

	d10.draw(this.g);
	d11.draw(this.g);
	d12.draw(this.g);
	d13.draw(this.g);

	visualizeHelper();
}

// **************************************************

void visualizeHelper() {

	// visualize the center of the stage

	// strokeWeight(1);
	// stroke(#666666);
	// noFill();
	// line(0, h, stageW, h);
	// line(w, 0, w, stageH);

	// keep track of the FPS in the title bar

	surface.setTitle(
		"FPS: " + (int)frameRate
	);
}
