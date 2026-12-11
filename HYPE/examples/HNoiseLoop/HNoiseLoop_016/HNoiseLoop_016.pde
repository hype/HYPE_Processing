import hype.*;
import hype.extended.behavior.HNoiseLoop;
import hype.extended.behavior.HOscillator;
import hype.extended.behavior.HSwarm;
import hype.extended.colorist.HColorPool;
import hype.extended.layout.HGridLayout;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #242424;

// **************************************************

// GRID / the flat ground the terrain is built on

int          gridCols = 150;
int          gridRows = 180;
int          gridSpacing = 20;
int          gridStartX = -(gridSpacing * (gridCols-1))/2;
int          gridStartY = -2100;
int          numAssets = gridCols * gridRows;HGridLayout  layout = new HGridLayout().startX(gridStartX).startY(gridStartY).spacing(gridSpacing, gridSpacing).cols(gridCols);
PVector[]    pos = new PVector[numAssets];
float[]      dHeight = new float[numAssets];

// **************************************************

// TERRAIN / one HNoiseLoop for each column of the grid

HNoiseLoop[] noiseLoop = new HNoiseLoop[gridCols];
int          terrainRows = 2000;
float        terrainHeight = 900;
float        terrainScale = 0.03;

// **************************************************

// CAMERA + MOVEMENT

float        tilt = 45;
float        speed = 0.1;
float        scroll = 0;
float        pullBack = 300;

// **************************************************

// LIGHTS / 3 colored lights that swarm around above the terrain

int           numLights = 3;
HEllipse[]    d = new HEllipse[numLights];
HEllipse[]    marker = new HEllipse[numLights];
HSwarm[]      swarm = new HSwarm[numLights];
HOscillator[] oscZ = new HOscillator[numLights];
HColorPool    colors = new HColorPool( #0095A8, #40A629, #FF3300 );
PVector[]     goal = new PVector[numLights];
int           lightEdge = 50;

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
		pos[i] = layout.getNextPoint();
	}

	for (int c = 0; c < gridCols; ++c) {
		noiseLoop[c] = new HNoiseLoop();
		noiseLoop[c].range(0, terrainHeight);
		noiseLoop[c].noiseDetail(terrainScale);
		noiseLoop[c].loopLength(1);
		noiseLoop[c].frameRate(terrainRows);
		noiseLoop[c].noiseOffset(100);
		noiseLoop[c].radius( (terrainRows / TWO_PI) + c );
	}

	fillTerrain();

	for (int i = 0; i < numLights; ++i) {
		goal[i] = new PVector(-450 + (i * 450), (i == 1) ? 0 : -300);

		d[i] = new HEllipse(5);
		d[i].loc( goal[i].x + (int)random(-100, 100), goal[i].y + (int)random(-100, 100) );

		marker[i] = new HEllipse(5);
		marker[i].strokeWeight(2).stroke(0).fill( colors.getColorAt(i) ).anchorAt(H.CENTER);

		swarm[i] = new HSwarm().addTarget(d[i]).speed(5).turnEase(0.012).twitch(20).addGoal(goal[i].x, goal[i].y);

		oscZ[i] = new HOscillator().range(250, 400).speed(0.05).freq(5).currentStep(i*10);
	}
}

void draw() {
	background(clrBg);

	scroll += speed;

	if (scroll >= 1) {
		scroll -= 1;
		addRow();
	}

	push();
		translate(w, h + 300, -pullBack);
		rotateX( radians(tilt) );

		ambientLight(40, 40, 40);
		lightFalloff(0.5, 0, 0.000001);

		for (int i = 0; i < numLights; ++i) {
			swarm[i].run();
			oscZ[i].run();
			d[i].z( oscZ[i].cur() );

			marker[i].loc( screenX(d[i].x(), d[i].y(), d[i].z()), screenY(d[i].x(), d[i].y(), d[i].z()) );

			color clr = colors.getColorAt(i);
			pointLight(red(clr), green(clr), blue(clr), d[i].x(), d[i].y(), d[i].z());
		}

		float slide = scroll * gridSpacing;

		noStroke();
		fill(#CCCCCC);

		for (int r = 0; r < gridRows-1; ++r) {
			beginShape(TRIANGLE_STRIP);

			for (int c = 0; c < gridCols; ++c) {
				int i = (r * gridCols) + c;
				int j = i + gridCols;

				vertex(pos[i].x, pos[i].y + slide, dHeight[i]);
				vertex(pos[j].x, pos[j].y + slide, dHeight[j]);
			}

			endShape();
		}
	pop();

	hint(DISABLE_DEPTH_TEST);
	noLights();

	for (int i = 0; i < numLights; ++i) {
		marker[i].draw(this.g);
	}

	hint(ENABLE_DEPTH_TEST);

	visualizeHelper();
}

// **************************************************

float rowFade(int row) {
	return constrain( (row + scroll) / 6.0, 0, 1 );
}

void addRow() {
	for (int i = numAssets-1; i >= gridCols; --i) {
		dHeight[i] = dHeight[i - gridCols];
	}

	for (int c = 0; c < gridCols; ++c) {
		noiseLoop[c].run();
		dHeight[c] = noiseLoop[c].cur();
	}
}

void fillTerrain() {
	for (int r = 0; r < gridRows; ++r) {
		addRow();
	}
}

// **************************************************

void keyPressed() {
	if (key == ' ') {
		noiseSeed( (long)random(100000) );
		fillTerrain();
	}
}

// **************************************************

void visualizeHelper() {

	// keep track of the FPS in the title bar

	surface.setTitle(
		"FPS: " + (int)frameRate
	);
}
