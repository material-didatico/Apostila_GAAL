//-----------------------------------------------------------------------------

import "../../0-common/asy/utils.ah" as utils;
import "conicas.ah" as conicas;

size(0, 70mm);

real xmin = -6;
real xmax =  6;
real ymin = -6;
real ymax =  6;

draw_axes(xmin, xmax, 1, ymin, ymax, 1);

pen p_curve = pens[0];
pen p_dot   = pens[0] + 5pt;

//-----------------------------------------------------------------------------

real p = 1;
pair c = (0, 0);

pair AA = conicas.eval_parabola_h(-4, p, c, 0);
pair BB = conicas.eval_parabola_h(-2, p, c, 0);
pair CC = conicas.eval_parabola_h( 0, p, c, 0);
pair DD = conicas.eval_parabola_h( 2, p, c, 0);
pair EE = conicas.eval_parabola_h( 4, p, c, 0);

conicas.draw_parabola_h( xmin, xmax, p, c, 0, p_curve );

dot(AA, p_dot);
dot(BB, p_dot);
dot(CC, p_dot);
dot(DD, p_dot);
dot(EE, p_dot);

label( "$(" + string(AA.x) + ", " + string(AA.y) + ")$", AA, NE, p_curve );
label( "$(" + string(BB.x) + ", " + string(BB.y) + ")$", BB, NE, p_curve );
label( "$(" + string(DD.x) + ", " + string(DD.y) + ")$", DD, SE, p_curve );
label( "$(" + string(EE.x) + ", " + string(EE.y) + ")$", EE, SE, p_curve );

clip_to_axis();

//-----------------------------------------------------------------------------
