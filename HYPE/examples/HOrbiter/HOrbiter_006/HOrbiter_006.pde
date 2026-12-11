import hype.*;
import hype.extended.behavior.HOrbiter;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

HEllipse   sun;

int        numPlanets = 3;
HEllipse[] planet = new HEllipse[numPlanets];
HOrbiter[] orbPlanet = new HOrbiter[numPlanets];

int        numMoons = 6; // 1 moon for the first planet, 2 for the second, 3 for the third
HEllipse[] moon = new HEllipse[numMoons];
HOrbiter[] orbMoon = new HOrbiter[numMoons];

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

	sun = new HEllipse(35);
	sun.noStroke().fill(#FF6600).anchorAt(H.CENTER).loc(w, h);

	int m = 0;           // counts the moons as they are handed out

	for (int i = 0; i < numPlanets; ++i) {
		planet[i] = new HEllipse(14);
		planet[i].noStroke().fill(#ECECEC).anchorAt(H.CENTER);

		orbPlanet[i] = new HOrbiter(w, h).radius( 140 + (i * 120) ).speed( 0.8 / (i+1) ).startAngle(i * 120);

		for (int j = 0; j <= i; ++j) {
			moon[m] = new HEllipse(5);
			moon[m].noStroke().fill(#0095A8).anchorAt(H.CENTER);

			// parent = circle the point of another orbiter / here, the planet
			// the moon's own circle is small and fast

			orbMoon[m] = new HOrbiter().parent( orbPlanet[i] ).radius( 30 + (j * 14) ).speed( 4 - j ).startAngle(j * 90);

			++m;
		}
	}
}

void draw() {
	background(clrBg);

	strokeWeight(1);
	noFill();

	sun.draw(this.g);

	for (int i = 0; i < numPlanets; ++i) {
		orbPlanet[i].run();
		planet[i].loc( orbPlanet[i].x(), orbPlanet[i].y() ).draw(this.g);

		// the circle this planet travels round

		stroke(#4D4D4D);
		noFill();
		ellipse(w, h, orbPlanet[i].radius() * 2, orbPlanet[i].radius() * 2);
	}

	for (int i = 0; i < numMoons; ++i) {
		// a moon would run its planet as well, but the planet has already run this frame, so it is left alone

		orbMoon[i].run();
		moon[i].loc( orbMoon[i].x(), orbMoon[i].y() ).draw(this.g);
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
