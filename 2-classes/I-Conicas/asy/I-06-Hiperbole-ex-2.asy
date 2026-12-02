//-----------------------------------------------------------------------------

import "../../0-common/asy/utils.ah" as utils;
import "conicas.ah" as conicas;

size(0, 70mm);

real xmin = -10;
real xmax =  10;
real ymin = -10;
real ymax =  10;

draw_axes(xmin, xmax, 2, ymin, ymax, 2);

pen p_curve = pens[0];
pen p_dot   = pens[0] + 5pt;

//-----------------------------------------------------------------------------

real a = 4; 
real b = 2; 
pair c = (0, 0);

conicas.draw_hyperbola_v( -4, 4, a, b, c, 0, p_curve );

//-----------------------------------------------------------------------------

pair A = ( 0, -a );
pair B = ( 0,  a );

dot(A, p_dot);
dot(B, p_dot);

label("$(0, -4)$", A, NE, p_curve );
label("$(0,  4)$", B, SE, p_curve );

clip_to_axis();

//-----------------------------------------------------------------------------
