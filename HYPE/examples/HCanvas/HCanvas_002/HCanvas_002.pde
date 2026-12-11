import hype.*;
import hype.extended.colorist.HColorPool;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

HColorPool colors = new HColorPool(#FFFFFF, #F7F7F7, #ECECEC, #333333, #0095A8, #00616F, #FF3300, #FF6600);
HCanvas    canvas1, canvas2, canvas3;
HRect      d1, d2, d3;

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

	canvas3 = new HCanvas(P3D).autoClear(false).fade(6).background(clrBg, 0);
	canvas2 = new HCanvas(P3D).autoClear(false).fade(4).background(clrBg, 0);
	canvas1 = new HCanvas(P3D).autoClear(false).fade(2).background(clrBg, 0);

	d1 = new HRect();
	d1.rounding(7).noStroke().anchorAt(H.CENTER).rotation(45);
	canvas1.add(d1);

	d2 = new HRect();
	d2.rounding(7).noStroke().anchorAt(H.CENTER).rotation(45);
	canvas2.add(d2);

	d3 = new HRect();
	d3.rounding(7).noStroke().anchorAt(H.CENTER).rotation(45);
	canvas3.add(d3);
}

void draw() {
	background(clrBg);

	int ranX = (int)random(stageW);
	int ranY = (int)random(stageH);

	int scale1 = 7 + ( (int)random(5)*7 );
	int scale2 = (scale1 + 14) + ( (int)random(10)*7 );
	int scale3 = (scale2 + 28) + ( (int)random(5)*14 );

	d1.fill( colors.getColor() ).size(scale1, scale1).anchorAt(H.CENTER).loc(ranX, ranY);
	d2.fill( colors.getColor() ).size(scale2, scale2).anchorAt(H.CENTER).loc(ranX, ranY);
	d3.fill( colors.getColor() ).size(scale3, scale3).anchorAt(H.CENTER).loc(ranX, ranY);

	canvas3.draw(this.g);
	canvas2.draw(this.g);
	canvas1.draw(this.g);

	visualizeHelper();
}

// **************************************************

void visualizeHelper() {

	// keep track of the FPS in the title bar

	surface.setTitle(
		"FPS: " + (int)frameRate
	);
}
