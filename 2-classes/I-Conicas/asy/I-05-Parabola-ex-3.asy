//-----------------------------------------------------------------------------

import "../../0-common/asy/utils.ah" as utils;
import "conicas.ah" as conicas;

size(0, 70mm);

real xmin = -3;
real xmax =  9;
real ymin = -4;
real ymax =  4;

draw_axes(xmin, xmax, 1, ymin, ymax, 1);

pen p_curve = pens[0];
pen p_dot   = pens[0] + 5pt;

//-----------------------------------------------------------------------------

real p = 3;
pair c = (3, -1);

pair AA = conicas.eval_parabola_v(-4, p, c, 0);
pair BB = conicas.eval_parabola_v(-2, p, c, 0);
pair CC = conicas.eval_parabola_v( 0, p, c, 0);
pair DD = conicas.eval_parabola_v( 2, p, c, 0);
pair EE = conicas.eval_parabola_v( 4, p, c, 0);

conicas.draw_parabola_v( -6, 6, p, c, 0, p_curve );

dot(AA, p_dot);
dot(BB, p_dot);
dot(CC, p_dot);
dot(DD, p_dot);
dot(EE, p_dot);

label( "$(" + string(CC.x) + ", " + string(CC.y) + ")$", CC, S,  p_curve );
label( "$\left( -1, \dfrac{ 1}{3}\right)$", AA, N, p_curve );
label( "$\left(  1, \dfrac{-2}{3}\right)$", BB, S, p_curve );
label( "$\left(  5, \dfrac{-2}{3}\right)$", DD, S, p_curve );
label( "$\left(  7, \dfrac{ 1}{3}\right)$", EE, N, p_curve );

clip_to_axis();

//-----------------------------------------------------------------------------
