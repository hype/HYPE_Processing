import hype.*;
import hype.extended.layout.HGridLayout;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

// the color presets are plain numbers that live in HYPE / reach them with H. in front

color[]     clr = {
	H.CLEAR,   // see-through white (0x00FFFFFF)
	H.WHITE,
	H.BLACK,
	H.LGREY,
	H.GREY,
	H.DGREY,
	H.RED,
	H.GREEN,
	H.BLUE,
	H.CYAN,
	H.YELLOW,
	H.MAGENTA
};

int         numAssets = clr.length;
HRect[]     d = new HRect[numAssets];
HGridLayout layout = new HGridLayout(3).spacing(295, 220).startLoc(15, 15);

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

		// a preset works anywhere a color does / here as the fill, and H.BLACK with an alpha of 150 as the stroke
		d[i] = new HRect(280, 206);
		d[i].strokeWeight(3).stroke(H.BLACK, 150).fill(clr[i]).loc(pt.x, pt.y);
	}

	// nothing moves, so draw() only has to run once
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
