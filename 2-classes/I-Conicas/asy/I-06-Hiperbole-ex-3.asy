//-----------------------------------------------------------------------------

import "../../0-common/asy/utils.ah" as utils;
import "conicas.ah" as conicas;

size(0, 70mm);

real xmin = -8;
real xmax = 10;
real ymin = -8;
real ymax =  4;

draw_axes(xmin, xmax, 1, ymin, ymax, 1);

pen p_curve = pens[0];
pen p_dot   = pens[0] + 5pt;

//-----------------------------------------------------------------------------

real a = 4; 
real b = 3; 
pair c = (1, -2); 

conicas.draw_hyperbola_h( -4, 4, a, b, c, 0, p_curve );

//-----------------------------------------------------------------------------

pair A = c + ( -a, 0 );
pair B = c + (  a, 0 );

dot(A, p_dot);
dot(B, p_dot);

label("$(-3, -2)$", A, W, p_curve );
label("$( 5, -2)$", B, E, p_curve );

clip_to_axis();

//-----------------------------------------------------------------------------
