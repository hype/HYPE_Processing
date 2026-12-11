import hype.*;
import hype.extended.behavior.HMagneticField;
import hype.extended.behavior.HRotate;
import hype.extended.behavior.HSwarm;
import hype.extended.layout.HGridLayout;

int   stageW = 900;
int   stageH = 900;
int   w, h;
color clrBg  = #000000;

// **************************************************

// GRID / the flat mesh, before the fields lift and sink it / (0,0) is the middle of the mesh

int            gridCols = 61;
int            gridRows = 61;
int            gridSpacing = 22;
int            gridStartX = -((gridCols-1) * gridSpacing) / 2;
int            gridStartY = -((gridRows-1) * gridSpacing) / 2;
int            numAssets = gridCols * gridRows;
HGridLayout    layout = new HGridLayout().startX(gridStartX).startY(gridStartY).spacing(gridSpacing, gridSpacing).cols(gridCols);

PVector[]      pos = new PVector[numAssets];                          // where each point sits on the flat grid
float[]        dHeight = new float[numAssets];                        // how far the fields lift it (+) or sink it (-)

// **************************************************

// FIELDS / one for the poles that push, one for the poles that pull, so each can have its own numbers
// the poles ride on swarming points

HMagneticField fieldRepel = new HMagneticField();
float          repelPull = 1200;                                      // how far the lift of a pushing pole spreads / bigger = a wider hill
float          repelHeight = 220;                                     // how high a pushing pole lifts the mesh, right at the pole

HMagneticField fieldAttract = new HMagneticField();
float          attractPull = 1200;                                    // how far the pull of a pulling pole spreads / bigger = a wider pit
float          attractDepth = 220;                                    // how deep a pulling pole sinks the mesh, right at the pole

int            numMagnets = 6;
HSphere[]      dMagnet = new HSphere[numMagnets];                     // a small ball for each pole / a ball looks the same from every side, however the mesh is turned
HSwarm         swarm = new HSwarm().speed(3).turnEase(0.013).twitch(10);

// **************************************************

// CAMERA

float          tilt = 58;                                             // how far the mesh is tilted back / 0 = seen from above, 90 = seen from the side
HRotate        r1 = new HRotate().speedZ(0.15);                       // turns the mesh like a lazy susan / degrees each frame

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
		pos[i] = layout.getNextPoint();                               // the layout hands out the grid, left to right, far to near
	}

	swarm.addGoal(0, 0);                                              // the middle of the mesh

	for (int i = 0; i < numMagnets; ++i) {
		dMagnet[i] = new HSphere();
		dMagnet[i].size(5).noStroke().anchorAt(H.CENTER).loc( (int)random(-400, 400), (int)random(-400, 400) );

		swarm.addTarget(dMagnet[i]);

		// the first half push, the second half pull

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

	// lift and sink the mesh / the harder the pushing poles push at a point, the higher it rises
	// the harder the pulling poles pull, the deeper it sinks

	for (int i = 0; i < numAssets; ++i) {
		float up = strength(fieldRepel, pos[i].x, pos[i].y, repelPull, repelHeight);
		float down = strength(fieldAttract, pos[i].x, pos[i].y, attractPull, attractDepth);

		dHeight[i] = up - down;
	}

	r1.run();

	push();
		translate(w, h + 60);
		rotateX( radians(tilt) );                                     // tilt the mesh back
		rotateZ( r1.curRad() );                                       // spin it round its own middle

		// the black mesh / one strip of triangles between each row and the row in front of it
		// it has no lines of its own / its job is to hide the lines of the hills behind it

		noStroke();
		fill(clrBg);

		for (int r = 0; r < gridRows-1; ++r) {
			beginShape(TRIANGLE_STRIP);

			for (int c = 0; c < gridCols; ++c) {
				int i = (r * gridCols) + c;                           // this point
				int j = i + gridCols;                                 // the point in front of it, on the next row

				vertex(pos[i].x, pos[i].y, dHeight[i]);
				vertex(pos[j].x, pos[j].y, dHeight[j]);
			}

			endShape();
		}

		// the mesh / a line from every point to the point on its right, and to the point in front of it

		strokeWeight(1);
		stroke(#ECECEC, 150);
		noFill();

		for (int r = 0; r < gridRows; ++r) {
			for (int c = 0; c < gridCols; ++c) {
				int i = (r * gridCols) + c;

				if (c < gridCols-1) line(pos[i].x, pos[i].y, dHeight[i], pos[i+1].x, pos[i+1].y, dHeight[i+1]);
				if (r < gridRows-1) line(pos[i].x, pos[i].y, dHeight[i], pos[i+gridCols].x, pos[i+gridCols].y, dHeight[i+gridCols]);
			}
		}

		// the poles / orange = pushes, green = pulls / each marker sits on the mesh, at the height the mesh has there

		sphereDetail(8);

		for (int i = 0; i < numMagnets; ++i) {
			dMagnet[i].z( heightAt(dMagnet[i].x(), dMagnet[i].y()) + 5 ).draw(this.g);
		}
	pop();

	visualizeHelper();
}

// **************************************************

float heightAt(float x, float y) {
	// how high is the mesh at this spot ?
	// find the column and the row of the grid point nearest to the spot, and read its height

	int col = constrain( round( (x - gridStartX) / gridSpacing ), 0, gridCols-1 );
	int row = constrain( round( (y - gridStartY) / gridSpacing ), 0, gridRows-1 );

	return dHeight[ (row * gridCols) + col ];
}

float strength(HMagneticField field, float x, float y, float pull, float limit) {
	// how strongly does this field act on a point that sits at x, y ?
	// getForce() hands back a vector / its length is the strength, and that is all we need here

	float push = field.getForce(x, y).mag() * pull;

	// ease it off as it nears the limit / a hard stop would give every hill a flat top

	return limit * push / (push + limit);
}

// **************************************************

void visualizeHelper() {

	// keep track of the FPS in the title bar

	surface.setTitle(
		"FPS: " + (int)frameRate
	);
}
