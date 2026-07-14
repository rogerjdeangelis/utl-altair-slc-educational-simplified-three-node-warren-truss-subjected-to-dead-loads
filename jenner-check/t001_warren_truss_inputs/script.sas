/* Warren truss input datasets — the three DATA steps from
   utl-altair-slc-educational-simplified-three-node-warren-truss-subjected-to-dead-loads.sas
   The upstream libname points at d:/wpswrkx (an Altair SLC local path); here the
   datasets land in WORK so the geometry/elements/loads build stands on its own. */

data work.nodes_df;informat
ID 8.
X 8.
Y 8.
;input
ID X Y;
cards4;
1 0 0
2 6 0
3 3 5.196152
;;;;
run;quit;

data work.elements_df;informat
id 8.
node_i 8.
node_j 8.
A 8.
;input
id node_i node_j A;
cards4;
1 1 2 0.001
2 1 3 0.001
3 2 3 0.001
;;;;
run;quit;

data work.loads_df;informat
case $4.
node_id 8.
Fx 8.
Fy 8.
;input
case node_id Fx Fy;
cards4;
Dead 3 0 -50
;;;;
run;quit;

proc print data=work.nodes_df;    run;
proc print data=work.elements_df; run;
proc print data=work.loads_df;    run;
