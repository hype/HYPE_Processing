import hype.*;
import hype.extended.colorist.HColorPool;
import hype.extended.layout.HShapeLayout;

int    stageW = 900;
int    stageH = 900;
int    w, h;
color  clrBg  = #242424;
String pathToData = "../data/";

// **************************************************

HText        hitShape;
int          numAssets = 3000;
HRect[]      d = new HRect[numAssets];
HShapeLayout layout;
HColorPool   colors = new HColorPool(#FFFFFF, #F7F7F7, #ECECEC, #333333, #0095A8, #00616F, #FF3300, #FF6600);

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

	// type size of "60" and .size(420) acting odd / better to use trans .PNG for type

	PFont type = createFont(pathToData + "DroidSerifBold.ttf", 60);
	hitShape = new HText("Hi", 60, type);
	hitShape.noStroke().fill(#237D26).anchorAt(H.CENTER).size(420).loc(w, h); // this shape is never drawn / it only tells the layout where the points can land

	layout = new HShapeLayout().target(hitShape);

	for (int i = 0; i < numAssets; ++i) {
		PVector pt = layout.getNextPoint();

		d[i] = new HRect(6);
		d[i].rounding(3).noStroke().fill( colors.getColor() ).anchorAt(H.CENTER).rotation(45).loc(pt.x, pt.y);
		if ( !layout.hasPoint() ) d[i].visibility(false);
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
