import hype.*;
import hype.extended.behavior.HMagneticField;
import hype.extended.behavior.HSwarm;
import hype.extended.layout.HGridLayout;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #000000;

// **************************************************

// GRID / the flat mesh, before the field bends it / it runs a little past every edge of the stage

int            gridCols = 30;
int            gridRows = 30;
int            gridSpacing = 30;
int            gridStartX = (stageW - ((gridCols-1) * gridSpacing)) / 2;
int            gridStartY = (stageH - ((gridRows-1) * gridSpacing)) / 2;
int            numAssets = gridCols * gridRows;
HGridLayout    layout = new HGridLayout().startX(gridStartX).startY(gridStartY).spacing(gridSpacing, gridSpacing).cols(gridCols);

PVector[]      pos = new PVector[numAssets];                          // where each point sits on the flat grid
PVector[]      bent = new PVector[numAssets];                         // where the field has pushed it to

// **************************************************

// FIELDS / one for the poles that push, one for the poles that pull, so each can have its own numbers
// the poles ride on swarming points

HMagneticField fieldRepel = new HMagneticField();
float          repelPull = 400;                                       // how hard the pushing poles push the mesh / bigger = the bend reaches further
float          repelLimit = 200;                                      // the furthest they can push one point, in pixels / about the radius of each hole

HMagneticField fieldAttract = new HMagneticField();
float          attractPull = 400;                                     // how hard the pulling poles pull the mesh / bigger = the bend reaches further
float          attractLimit = 40;                                     // the furthest they can pull one point, in pixels / bigger = a tighter, bigger knot

int            numMagnets = 6;
HEllipse[]     dMagnet = new HEllipse[numMagnets];
HSwarm         swarm = new HSwarm().speed(6).turnEase(0.03).twitch(20);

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
		pos[i] = layout.getNextPoint();                               // the layout hands out the grid, left to right, top to bottom
		bent[i] = new PVector();
	}

	swarm.addGoal(w, h);

	for (int i = 0; i < numMagnets; ++i) {
		dMagnet[i] = new HEllipse(4);
		dMagnet[i].noStroke().anchorAt(H.CENTER).loc( (int)random(stageW), (int)random(stageH) );

		swarm.addTarget(dMagnet[i]);

		// the first half push the mesh away, the second half pull it in

		if (i < numMagnets/2) {
			fieldRepel.addPole(dMagnet[i].x(), dMagnet[i].y(), 3);    // x, y, north polarity / strength =  3 / repel
			dMagnet[i].fill(#FF3300);
		} else {
			fieldAttract.addPole(dMagnet[i].x(), dMagnet[i].y(), -3); // x, y, south polarity / strength = -3 / attract
			dMagnet[i].fill(#80C41C);
		}
	}
}

void draw() {
	background(clrBg);

	// move the swarm, and carry each pole along on its point

	swarm.run();

	for (int i = 0; i < numMagnets; ++i) {
		if (i < numMagnets/2) fieldRepel.pole(i).loc( dMagnet[i].x(), dMagnet[i].y() );
		else                  fieldAttract.pole(i - numMagnets/2).loc( dMagnet[i].x(), dMagnet[i].y() );
	}

	// bend the mesh / every point asks both fields how hard, and which way, it is pushed where it sits

	for (int i = 0; i < numAssets; ++i) {
		PVector push = bend(fieldRepel, pos[i].x, pos[i].y, repelPull, repelLimit);
		PVector pull = bend(fieldAttract, pos[i].x, pos[i].y, attractPull, attractLimit);

		bent[i].set(pos[i].x + push.x + pull.x, pos[i].y + push.y + pull.y);
	}

	// the mesh / a line from every point to the point on its right, and to the point below it

	strokeWeight(1);
	stroke(#ECECEC, 150);
	noFill();

	for (int r = 0; r < gridRows; ++r) {
		for (int c = 0; c < gridCols; ++c) {
			int i = (r * gridCols) + c;

			if (c < gridCols-1) line(bent[i].x, bent[i].y, bent[i+1].x, bent[i+1].y);
			if (r < gridRows-1) line(bent[i].x, bent[i].y, bent[i+gridCols].x, bent[i+gridCols].y);
		}
	}

	// the poles / orange = pushes, green = pulls

	for (int i = 0; i < numMagnets; ++i) {
		dMagnet[i].draw(this.g);
	}

	visualizeHelper();
}

// **************************************************

PVector bend(HMagneticField field, float x, float y, float pull, float limit) {
	// how far, and which way, does this field move a point that sits at x, y ?

	PVector force = field.getForce(x, y);

	// turn the pull of the field into pixels

	force.mult(pull);

	// ease the push off as it nears the limit / a hard stop would leave a crease in the mesh

	float push = force.mag();
	if (push > 0) force.setMag( limit * push / (push + limit) );

	return force;
}

// **************************************************

void visualizeHelper() {

	// keep track of the FPS in the title bar

	surface.setTitle(
		"FPS: " + (int)frameRate
	);
}
