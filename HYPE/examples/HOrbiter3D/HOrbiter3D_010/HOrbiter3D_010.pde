import hype.*;
import hype.extended.behavior.HOrbiter3D;
import hype.extended.colorist.HColorPool;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

int          numAssets = 100;
HSphere      d1;
HSphere[]    d = new HSphere[numAssets];
HOrbiter3D[] orb = new HOrbiter3D[numAssets];
HColorPool   colors = new HColorPool(#333333, #494949, #5F5F5F, #707070, #7D7D7D, #888888, #949494, #A2A2A2, #B1B1B1, #C3C3C3, #D6D6D6, #EBEBEB, #FFFFFF);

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

	d1 = new HSphere();
	d1.size(280).noStroke().fill(#666666).anchorAt(H.CENTER).loc(w, h);

	for (int i = 0; i < numAssets; ++i) {
		int ranSize = 14 + ( (int)random(3)*10 );

		d[i] = new HSphere();
		d[i].size(ranSize).noStroke().fill( colors.getColor() ).anchorAt(H.CENTER);

		orb[i] = new HOrbiter3D(w, h, 0).zSpeed( random(-1.5, 1.5) ).ySpeed( random(-0.5, 0.5) ).radius(273).zAngle( (int)random(360) ).yAngle( (int)random(360) );
	}
}

void draw() {
	background(clrBg);

	pointLight(100, 0, 0, w, stageH, 280);     // under red light
	pointLight(51, 153, 153, w, -70, 210);     // over teal light
	pointLight(204, 204, 204, w, h - 70, 700); // mid light gray light

	sphereDetail(20);

	d1.draw(this.g);

	for (int i = 0; i < numAssets; ++i) {
		orb[i].radius( floor(random(266, 308)) );
		orb[i].run();
		d[i].loc( orb[i].x(), orb[i].y(), orb[i].z() ).draw(this.g);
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
