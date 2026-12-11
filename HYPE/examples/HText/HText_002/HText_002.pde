import hype.*;
import hype.extended.colorist.HColorPool;

int    stageW = 900;
int    stageH = 900;
int    w, h;
color  clrBg  = #242424;
String pathToData = "../data/";

// **************************************************

int        numAssets = 100;
HText[]    d = new HText[numAssets];
String[]   letters = { "q", "w", "e", "r", "t", "y" };
HColorPool colors = new HColorPool(#FFFFFF, #F7F7F7, #ECECEC, #333333, #0095A8, #00616F, #FF3300, #FF6600);
PFont      font1;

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

	// letters overlap / without this, the see-through corners of one letter cut pieces out of the letters behind it

	hint(DISABLE_DEPTH_TEST);

	// prepare the font at the biggest size it is shown at (24 x 19) / a small font scaled up turns blurry

	font1 = createFont(pathToData + "DroidSerifBoldItalic.ttf", 456);

	for (int i = 0; i < numAssets; ++i) {
		// one of the six letters, picked at random
		d[i] = new HText( letters[ (int)random(letters.length) ], 24, font1 );

		// scale() multiplies the size / 1, 3, 5 ... 19 times the 24 it starts at
		d[i].fill( colors.getColor() ).scale( ((int)random(10)*2) + 1 ).anchorAt(H.CENTER).loc( (int)random(stageW), (int)random(stageH) );
	}

	noLoop();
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
