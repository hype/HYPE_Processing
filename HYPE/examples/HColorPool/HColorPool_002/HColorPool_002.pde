import hype.*;
import hype.extended.behavior.HRotate;
import hype.extended.colorist.HColorPool;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

int         numAssets = 100;
HDrawable[] d = new HDrawable[numAssets];                          // HDrawable = any HYPE shape / this array holds both HRect and HEllipse objects
float[]     dRotation = new float[numAssets];                      // the rotation each object starts with
HRotate[]   r = new HRotate[numAssets];
HColorPool  colors = new HColorPool()
	.add(#FFFFFF, 9)                                               // add(color, how many times) / a color added 9 times is picked 9 times as often
	.add(#ECECEC, 9)
	.add(#CCCCCC, 9)
	.add(#333333, 3)
	.add(#0095A8, 2)
	.add(#00616F, 2)
	.add(#FF3300)                                                  // add(color) / added once
	.add(#FF6600)
;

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
		if ((int)random(14) == 0) d[i] = new HRect().rounding(14); // about 1 object in 14 is a rounded rect
		else                      d[i] = new HEllipse();           // the rest are circles

		int _s = 35+((int)random(3)*35);                           // 3 possible random sizes = 35, 70, 105

		d[i].noStroke().fill( colors.getColor() ).size(_s).anchor(_s/4, _s/4).loc( (int)random(stageW), (int)random(stageH) );

		dRotation[i] = (int)random(360);
		r[i] = new HRotate().speedZ( random(-4, 4) );
	}
}

void draw() {
	background(clrBg);

	for (int i = 0; i < numAssets; ++i) {
		r[i].run();
		d[i].rotation( dRotation[i] + r[i].cur() ).draw(this.g);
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
