import hype.*;
import hype.extended.behavior.HOrbiter3D;
import hype.extended.behavior.HOscillator;
import hype.extended.layout.HSphereLayout;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

int            numAssets = 200;
HIcosahedron[] d = new HIcosahedron[numAssets];
HSphereLayout  layout = new HSphereLayout()
	.startLoc(stageW/2, stageH/2, 0)
	.radius(280)
	.useSpiral()
	.numPoints(200)
	.phiModifier(3.0001)
;
int            dSize = 28;

// **************************************************

HOscillator[]  oscS = new HOscillator[numAssets];                // scale
HOrbiter3D     orb1, orb2;                                       // 2 points that orbit the sphere / each one carries a colored light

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
		PVector ax = layout.getRotationAxis();

		d[i] = new HIcosahedron();
		d[i].size(dSize).noStroke().rotationX( layout.getRotationX() ).rotationOnAxis( layout.getRotationAxisAngle(), ax.x, ax.y, ax.z ).loc(pt.x, pt.y, pt.z);

		oscS[i] = new HOscillator().range(0.5, 1.5).speed(1.5).freq(1.6).currentStep(i*3);
	}

	orb1 = new HOrbiter3D(w, h, 0).zSpeed(random(0.0, 2.0) + 0.5).ySpeed(random(0.0, 2.0) + 0.5).radius(350).zAngle( (int)random(360) ).yAngle( (int)random(360) );
	orb2 = new HOrbiter3D(w, h, 0).zSpeed(random(0.0, 2.0) + 1.0).ySpeed(random(0.0, 2.0) + 0.5).radius(420).zAngle( (int)random(360) ).yAngle( (int)random(360) );
}

void draw() {
	background(clrBg);

	push();
		if (mousePressed) {
			translate(w, h);
			rotateX( map(mouseY, 0, stageH, -PI, PI) );
			rotateY( map(mouseX, 0, stageW, -PI, PI) );
			translate(-w, -h);
		}

		orb1.run();
		orb2.run();

		pointLight( 35,  35,  35, w, stageH/2.5, 420);           // gray
		pointLight(255,   0, 156, orb1.x(), orb1.y(), orb1.z()); // magenta / follows orb1
		pointLight(  0, 100, 180, orb2.x(), orb2.y(), orb2.z()); // blue / follows orb2

		for (int i = 0; i < numAssets; ++i) {
			oscS[i].run();
			d[i].size( dSize * oscS[i].cur() ).draw(this.g);
		}

		visualizeHelper();
	pop();
}

// **************************************************

void visualizeHelper() {

	// visualize the center of the stage

	strokeWeight(1);
	noFill();
	stroke(#FF0000);
	line(0, h, stageW, h);
	stroke(#00FF00);
	line(w, 0, w, stageH);
	stroke(#0000FF);
	line(w, h, -450, w, h, 450);

	// keep track of the FPS in the title bar

	surface.setTitle(
		"FPS: " + (int)frameRate
	);
}
