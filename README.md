# utl-altair-slc-educational-simplified-three-node-warren-truss-subjected-to-dead-loads
Altair slc educational simplified three node warren truss subjected to dead loads
    %let pgm=utl-altair-slc-educational-simplified-three-node-warren-truss-subjected-to-dead-loads;

    %stop_submission;

    Altair slc educational simplified three node warren truss subjected to dead loads

    Too long to post here, see github
    https://github.com/rogerjdeangelis/utl-altair-slc-educational-simplified-three-node-warren-truss-subjected-to-dead-loads

    Note Python can handle much more complcated truss designs. Python suppots cery flexible Finite Eliment Methods


    WHAT WE WANT

                Classic Warren Truss DEAD LOAD E1, E2 and E3 Reactions

               |---------------------6 Meters----------------------|
               0                                                   6
         |-----+---------------------------------------------------+---------------
     Y()m)|                               X                                        | Y(m)
       6 +                                                                        + 6
         | 5.196 m                                                                |
         |  --                        DEAD LOAD                                   |
         |  |                          Node 3                                     |
         |  |                             *                                       |
       5 +  |                            /\                                       + 5
         |  |                           / |\                                      |
         |  |                          /  | \                                     |
         |  |                         /   |  \                                    |
         |  |                        /    |   \                                   |
       4 +  |                       / DEAD|50kN\                                  + 4
         |  |                      /  LOAD|     \                                 |
         |  |                     /       V      \                                |
         |  |       E2 -28.87 kN /  5 Metric Tons \                               |
         |  |                   /                  \ E3 -28.87 kN                 |
       3 +  |    DEAD LOAD     / Nodes Axis React   \                             + 3
         |  |    Compression  /  Node1  X   -0.0 kN  \   DEAD LOAD                |
         |  |    E2 Diagonal /   Node1  Y   25.0 kN   \  Compression              |
         |  |               /    Node2  Y   25.0 kN    \  E3 Diagonal             |
         |  |              /                            \  -25/sin(60°) =28.87    |
       2 +  |             /     ID  Force        Type    \                        + 2
         |  |            /      E1  14.43     Tension     \                       |
         |  |           /       E2 -28.87 Compression      \                      |
         |  |          /        E3 -28.87 Compression       \                     |
         |  |         /                                      \                    |
       1 +  |        /                                        \                   + 1
         |  |       /                                          \                  |
         |  |      /                                            \                 |
         |  |     /            E1 with DEAD LOAD                 \                |
         |  |    /     14.43 kN  1.44 metric tons of Tension       \              |
       0 +  --  *------------------------------------------------- *              + 0
         |      0                        X                         6              |
         |      |--------------------6 Meters----------------------|              |
         |   Node 1                                            Node 2             |
         |     --       Roller prevents steel buckling?          _  Roller allows |
         |      \/                                              (_) for expansion |
         |   PIN                <- r1x = 0 ->                 Roller contraction  |
         |      |             l                                     |             |
         |      |                                                   |             |
         |      V                                                   V             |
         |   R1Y -Reaction      50 kN split evenly               R2Y -Reaction    |
         |     25 kN                                               25 kN          |
         |                                                                        |
         |------+---------------------------------------------------+-------------|
                0                        X                          6

    Note: Python 3.14: (surprised)
      Export Failed but Import worked (This surprised me)
         export data=wprkx.loads_df python=loads_df
      This import worked
        import data=wprkx.forces python=forces_df (needs more checkin)
        This eliminates parquet intermediate files

    /*                   _
    (_)_ __  _ __  _   _| |_ ___
    | | `_ \| `_ \| | | | __/ __|
    | | | | | |_) | |_| | |_\__ \
    |_|_| |_| .__/ \__,_|\__|___/
            |_|
    */

    libanme workx "d:/wpswrkx"; /*--- put in autoexec ---*/

    Proc datasets lib=workx kill nodetails nolist;
    run;

    options validvarname=v7; /*--- important ---*/
    data workx.nodes_df;informat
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


    data workx.elements_df;informat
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


    data workx.loads_df;informat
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

    /**************************************************************************************************************************/
    /*  WORKX.NODES_DF total obs=3  (Geometry)                                                                                */
    /*                                                                                                                        */
    /*  Obs    ID    X       Y                                                                                                */
    /*                                                                                                                        */
    /*   1      1    0    0.00000                                                                                             */
    /*   2      2    6    0.00000                                                                                             */
    /*   3      3    3    5.19615                                                                                             */
    /*                                                                                                                        */
    /*  WORKX.ELEMENTS_DF total obs=3 (LINES/CHORDS/GIRDERS)                                                                  */        */
    /*                                                                                                                        */
    /*                                                                                                                        */
    /*  Obs    ID    NODE_I    NODE_J      A                                                                                  */
    /*                                                                                                                        */
    /*   1      1       1         2      .001  Cross sectiom=n metets squared                                                 */
    /*   2      2       1         3      .001                                                                                 */
    /*   3      3       2         3      .001                                                                                 */
    /*                                                                                                                        */
    /*                                                                                                                        */
    /*  WORKX.LOADS_DF total obs=1 (LOADS)                                                                                    */
    /*                                                                                                                        */
    /*  Obs    CASE    NODE_ID    FX     FY                                                                                   */
    /*                                                                                                                        */
    /*   1     Dead       3        0    -50   -5 metric tons                                                                  */
    /**************************************************************************************************************************/

    /*
     _ __  _ __ ___   ___ ___  ___ ___
    | `_ \| `__/ _ \ / __/ _ \/ __/ __|
    | |_) | | | (_) | (_|  __/\__ \__ \
    | .__/|_|  \___/ \___\___||___/___/
    |_|
    */

    # Turn on if you want csvs
    # Optional: Export DataFrames to CSV files
    # reactions_df.to_csv('d:/csv/truss_reactions.csv', index=False)
    # forces_df.to_csv('d:/csv/truss_forces.csv', index=False)

    proc delete data=workx.forces_df workx.reactions_df;
    run;quit;

    options validvarname=v7;
    options set=PYTHONHOME "D:\py314";
    proc python;
    submit;
    import numpy as np
    import pandas as pd
    import pyreadstat as ps

    #           Classic Warren Truss DEAD LOAD E1, E2 and E3 Reactions
    #
    #           |---------------------6 Meters----------------------|
    #           0                                                   6
    #     |-----+---------------------------------------------------+---------------
    # Y(m)|                               X                                        | Y(m)
    #   6 +                                                                        + 6
    #     | 5.196 m                                                                |
    #     |  --                        DEAD LOAD                                   |
    #     |  |                          Node 3                                     |
    #     |  |                             *                                       |
    #   5 +  |                            /\                                       + 5
    #     |  |                           / |\                                      |
    #     |  |                          /  | \                                     |
    #     |  |                         /   |  \                                    |
    #     |  |                        /    |   \                                   |
    #   4 +  |                       / DEAD|50kN\                                  + 4
    #     |  |                      /  LOAD|     \                                 |
    #     |  |                     /       V      \                                |
    #     |  |       E2 -28.87 kN /  5 Metric Tons \                               |
    #     |  |                   /                  \ E3 -28.87 kN                 |
    #   3 +  |    DEAD LOAD     / Nodes Axis React   \                             + 3
    #     |  |    Compression  /  Node1  X   -0.0 kN  \   DEAD LOAD                |
    #     |  |    E2 Diagonal /   Node1  Y   25.0 kN   \  Compression              |
    #     |  |               /    Node2  Y   25.0 kN    \  E3 Diagonal             |
    #     |  |              /                            \  -25/sin(60°) =28.87    |
    #   2 +  |             /     ID  Force        Type    \                        + 2
    #     |  |            /      E1  14.43     Tension     \                       |
    #     |  |           /       E2 -28.87 Compression      \                      |
    #     |  |          /        E3 -28.87 Compression       \                     |
    #     |  |         /                                      \                    |
    #   1 +  |        /                                        \                   + 1
    #     |  |       /                                          \                  |
    #     |  |      /                                            \                 |
    #     |  |     /            E1 with DEAD LOAD                 \                |
    #     |  |    /     14.43 kN  1.44 metric tons of Tension       \              |
    #   0 +  --  *------------------------------------------------- *              + 0
    #     |      0                        X                         6              |
    #     |      |--------------------6 Meters----------------------|              |
    #     |   Node 1                                            Node 2             |
    #     |     --       Roller prevents steel buckling?          _  Roller allows |
    #     |      \/                                              (_) for expansion |
    #     |   PIN                <- r1x = 0 ->                 Roller contraction  |
    #     |      |             l                                     |             |
    #     |      |                                                   |             |
    #     |      V                                                   V             |
    #     |   R1Y -Reaction      50 kN split evenly               R2Y -Reaction    |
    #     |     25 kN                                               25 kN          |
    #     |                                                                        |
    #     |------+---------------------------------------------------+-------------|
    #            0                        X                          6

    def truss_analysis(nodes_df, elements_df, loads_df, E):
        """
        Analyze a 2D truss using the direct stiffness method

        Parameters:
        nodes_df: DataFrame with columns 'id', 'x', 'y'
        elements_df: DataFrame with columns 'id', 'node_i', 'node_j', 'a'
        loads_df: DataFrame with columns 'case', 'node_id', 'fx', 'fy'
        E: Young's modulus (kN/mÂ²)

        Returns:
        reactions_df: DataFrame with reactions for each support
        forces_df: DataFrame with elemental forces
        """

        nn = len(nodes_df)  # number of nodes
        ne = len(elements_df)  # number of elements
        ndof = 2 * nn  # total degrees of freedom

        # Initialize global stiffness matrix
        K = np.zeros((ndof, ndof))

        # Assemble global stiffness matrix
        for i in range(ne):
            # Use .loc with integer index and column name (not .iloc with string)
            n1 = int(elements_df.loc[i, 'node_i']) - 1  # zero-based indexing
            n2 = int(elements_df.loc[i, 'node_j']) - 1

            # Element geometry
            dx = nodes_df.loc[n2, 'x'] - nodes_df.loc[n1, 'x']
            dy = nodes_df.loc[n2, 'y'] - nodes_df.loc[n1, 'y']
            L = np.sqrt(dx**2 + dy**2)
            c = dx / L
            s = dy / L

            # Element stiffness matrix (4x4)
            ke = (E * float(elements_df.loc[i, 'a']) / L) * np.array([
                [c**2,  c*s, -c**2, -c*s],
                [c*s,  s**2, -c*s, -s**2],
                [-c**2, -c*s,  c**2,  c*s],
                [-c*s, -s**2,  c*s,  s**2]
            ])

            # Degrees of freedom for this element
            dofs = [2*n1, 2*n1+1, 2*n2, 2*n2+1]  # x1, y1, x2, y2

            # Assemble into global matrix
            for ii in range(4):
                for jj in range(4):
                    K[dofs[ii], dofs[jj]] += ke[ii, jj]

        # Boundary conditions
        # Node 1: pin (fix x and y) - DOFs 0 and 1
        # Node 2: roller (fix y only) - DOF 3
        fixed_dofs = [0, 1, 3]  # zero-based: Node1 x, Node1 y, Node2 y
        free_dofs = [i for i in range(ndof) if i not in fixed_dofs]

        # Extract submatrices
        Kff = K[np.ix_(free_dofs, free_dofs)]

        # Force vector (use first load case)
        F = np.zeros(ndof)
        node_idx = int(loads_df.loc[0, 'node_id']) - 1  # zero-based
        F[2*node_idx] = float(loads_df.loc[0, 'fx'])      # Fx
        F[2*node_idx+1] = float(loads_df.loc[0, 'fy'])    # Fy

        # Solve for displacements
        Ff = F[free_dofs]
        uf = np.linalg.solve(Kff, Ff)

        # Full displacement vector
        u = np.zeros(ndof)
        u[free_dofs] = uf

        # Calculate reactions at fixed DOFs
        R = K[fixed_dofs, :] @ u - F[fixed_dofs]

        # Create reactions DataFrame
        reactions_df = pd.DataFrame({
            'Support': ['Node 1', 'Node 1', 'Node 2'],
            'Direction': ['X', 'Y', 'Y'],
            'Reaction_kN': np.round(R, 2)
        })

        # Calculate member forces
        forces = calculate_member_forces(nodes_df, elements_df, E, u)

        # Create elemental forces DataFrame
        forces_df = pd.DataFrame({
            'Element_ID': elements_df['id'].values,
            'Force_kN': np.round(forces, 2),
            'Type': ['Tension' if f > 0 else 'Compression' for f in forces]
        })

        return reactions_df, forces_df

    def calculate_member_forces(nodes_df, elements_df, E, u):
        """Calculate forces in each truss member"""
        forces = []

        for i in range(len(elements_df)):
            n1 = int(elements_df.loc[i, 'node_i']) - 1
            n2 = int(elements_df.loc[i, 'node_j']) - 1

            # Element geometry
            dx = nodes_df.loc[n2, 'x'] - nodes_df.loc[n1, 'x']
            dy = nodes_df.loc[n2, 'y'] - nodes_df.loc[n1, 'y']
            L = np.sqrt(dx**2 + dy**2)
            c = dx / L
            s = dy / L

            # Displacements at element ends
            u1 = u[2*n1]
            v1 = u[2*n1+1]
            u2 = u[2*n2]
            v2 = u[2*n2+1]

            # Local displacement (along element axis)
            local_disp = (u2 - u1) * c + (v2 - v1) * s

            # Force = (EA/L) * local displacement (positive = tension)
            force = (E * float(elements_df.loc[i, 'a']) / L) * local_disp

            forces.append(force)

        return forces

    # ============================================
    # READ INPUT DATA FROM SAS DATASETS (not hardcoded)
    # ============================================

    # Read SAS datasets using pyreadstat
    nodes_df, meta = ps.read_sas7bdat('d:/wpswrkx/nodes_df.sas7bdat')
    elements_df, meta = ps.read_sas7bdat('d:/wpswrkx/elements_df.sas7bdat')
    loads_df, meta = ps.read_sas7bdat('d:/wpswrkx/loads_df.sas7bdat')

    # Convert column names to lowercase for consistency
    nodes_df.columns = nodes_df.columns.str.lower()
    elements_df.columns = elements_df.columns.str.lower()
    loads_df.columns = loads_df.columns.str.lower()

    # Display the data to verify
    print("=== INPUT DATA VERIFICATION ===")
    print("\nNodes DataFrame:")
    print(nodes_df)
    print("\nElements DataFrame:")
    print(elements_df)
    print("\nLoads DataFrame:")
    print(loads_df)

    # Material property
    E = 210e6  # Young's modulus in kPa (kN/mÂ²)

    # ============================================
    # RUN ANALYSIS
    # ============================================

    print("\n=== SIMPLE TRIANGULAR WARREN TRUSS ANALYSIS ===")
    print("=== 6m span with equilateral triangle (3 nodes only) ===\n")
    print("DEAD LOAD\n")

    # Run the analysis
    reactions_df, forces_df = truss_analysis(nodes_df, elements_df, loads_df, E)

    # Display reactions DataFrame
    print("=== REACTIONS [kN] ===")
    print(reactions_df.to_string(index=False))

    # Display elemental forces DataFrame
    print("\n=== ELEMENT FORCES [kN] (Dead Load) ===")
    print(forces_df.to_string(index=False))

    # Verification
    print("\n=== VERIFICATION ===")
    # Use .loc with integer index and column name
    R1y = float(reactions_df.loc[1, 'Reaction_kN'])  # Node 1 Y reaction
    R2y = float(reactions_df.loc[2, 'Reaction_kN'])  # Node 2 Y reaction
    R1x = float(reactions_df.loc[0, 'Reaction_kN'])  # Node 1 X reaction

    print(f"Vertical force balance: R1y + R2y = {R1y + R2y:.2f} kN (applied = 50.00 kN)")
    print(f"Horizontal force balance: R1x = {R1x:.2f} kN (applied Fx = 0 kN)")

    # Hand calculation verification
    print("\n=== HAND CALCULATION VERIFICATION ===")
    span = 6.0
    height = 5.196152
    P = 50
    L_diag = np.sqrt((span/2)**2 + height**2)

    E1_hand = P * span / (4 * height)
    E2_hand = -P * L_diag / (2 * height)

    print(f"Span = {span} m, Height = {height:.3f} m")
    print(f"Diagonal length = {L_diag:.2f} m")
    print(f"E1 (hand calc): +{E1_hand:.2f} kN (Tension)")
    print(f"E2/E3 (hand calc): {E2_hand:.2f} kN (Compression)")

    print("\n=== ANALYSIS COMPLETE ===")

    # Export DataFrames to Parquet files turn on if imprt fails
    # forces_df.to_parquet('d:/wpswrkx/forces_df.parquet', engine='pyarrow')
    # reactions_df.to_parquet('d:/wpswrkx/reactions_df.parquet', engine='pyarrow')

    # I was surprised that slx imprt worked - need to do more testing
    endsubmit;
    import python=forces_df data=workx.forces_df;
    import python=reactions_df data=workx.reactions_df;
    run;

    options validvarname=v7;
    proc print data=workx.forces_df;
    run;
    proc print data=workx.reactions_df;
    run;

    /**************************************************************************************************************************/
    /*  OUTPUT TABLES                                                                                                         */
    /*                                                                                                                        */
    /*  WORKX.REACTIONS_DF total obs=3                                                                                        */
    /*                                                                                                                        */
    /*                                                                                                                        */
    /*   SUPPORT    DIRECTION    REACTION_ KN                                                                                 */
    /*                                                                                                                        */
    /*   Node 1         X            0                                                                                        */
    /*   Node 1         Y           25         2.5 metric tons                                                                */
    /*   Node 2         Y           25                                                                                        */
    /*                                                                                                                        */
    /*                                                                                                                        */
    /*  WORKX.FORCES_DF total obs=3                                                                                           */
    /*                                                                                                                        */
    /*             METRIC TONS                                                                                                */
    /*  ELEMENT_ID  FORCE_KN    TYPE                                                                                          */
    /*                                                                                                                        */
    /*     E1         14.43     Tension                                                                                       */
    /*     E2        -28.87     Compression                                                                                   */
    /*     E3        -28.87     Compression                                                                                   */
    /*                                                                                                                        */
    /*------------------------------------------------------------------------------------------------------------------------*/
    /*                                                                                                                        */
    /* PYTHON LIST OUTPUT                                                                                                     */
    /*                                                                                                                        */
    /*  Altair SLC                                                                                                            */
    /*  LIST: 18:38:57                                                                                                        */
    /*  Altair SLC                                                                                                            */
    /*                                                                                                                        */
    /*  The PYTHON Procedure                                                                                                  */
    /*                                                                                                                        */
    /*  === INPUT DATA VERIFICATION ===                                                                                       */
    /*                                                                                                                        */
    /*                                                                                                                        */
    /*  Nodes DataFrame:                                                                                                      */
    /*                                                                                                                        */
    /*      id    x         y                                                                                                 */
    /*  0  1.0  0.0  0.000000                                                                                                 */
    /*  1  2.0  6.0  0.000000                                                                                                 */
    /*  2  3.0  3.0  5.196152                                                                                                 */
    /*                                                                                                                        */
    /*                                                                                                                        */
    /*  Elements DataFrame:                                                                                                   */
    /*                                                                                                                        */
    /*      id  node_i  node_j      a                                                                                         */
    /*  0  1.0     1.0     2.0  0.001                                                                                         */
    /*  1  2.0     1.0     3.0  0.001                                                                                         */
    /*  2  3.0     2.0     3.0  0.001                                                                                         */
    /*                                                                                                                        */
    /*                                                                                                                        */
    /*  Loads DataFrame:                                                                                                      */
    /*                                                                                                                        */
    /*     case  node_id   fx    fy                                                                                           */
    /*  0  Dead      3.0  0.0 -50.0                                                                                           */
    /*                                                                                                                        */
    /*                                                                                                                        */
    /*  === SIMPLE TRIANGULAR WARREN TRUSS ANALYSIS ===                                                                       */
    /*                                                                                                                        */
    /*  === 6m span with equilateral triangle (3 nodes only) ===                                                              */
    /*                                                                                                                        */
    /*  DEAD LOAD                                                                                                             */
    /*                                                                                                                        */
    /*  === REACTIONS [kN] ===                                                                                                */
    /*                                                                                                                        */
    /*  Support Direction  Reaction_kN                                                                                        */
    /*   Node 1         X         -0.0                                                                                        */
    /*   Node 1         Y         25.0                                                                                        */
    /*   Node 2         Y         25.0                                                                                        */
    /*                                                                                                                        */
    /*                                                                                                                        */
    /*  === ELEMENT FORCES [kN] (Dead Load) ===                                                                               */
    /*                                                                                                                        */
    /*   Element_ID  Force_kN        Type                                                                                     */
    /*          1.0     14.43     Tension                                                                                     */
    /*          2.0    -28.87 Compression                                                                                     */
    /*          3.0    -28.87 Compression                                                                                     */
    /*                                                                                                                        */
    /*                                                                                                                        */
    /*  === VERIFICATION ===                                                                                                  */
    /*                                                                                                                        */
    /*  Vertical force balance: R1y + R2y = 50.00 kN (applied = 50.00 kN)                                                     */
    /*                                                                                                                        */
    /*  Horizontal force balance: R1x = -0.00 kN (applied Fx = 0 kN)                                                          */
    /*                                                                                                                        */
    /*                                                                                                                        */
    /*  === HAND CALCULATION VERIFICATION ===                                                                                 */
    /*                                                                                                                        */
    /*  Span = 6.0 m, Height = 5.196 m                                                                                        */
    /*                                                                                                                        */
    /*  Diagonal length = 6.00 m                                                                                              */
    /*                                                                                                                        */
    /*  E1 (hand calc): +14.43 kN (Tension)                                                                                   */
    /*                                                                                                                        */
    /*  E2/E3 (hand calc): -28.87 kN (Compression)                                                                            */
    /*                                                                                                                        */
    /*                                                                                                                        */
    /*  === ANALYSIS COMPLETE ===                                                                                             */
    /*                                                                                                                        */
    /*  Altair SLC                                                                                                            */
    /*                                                                                                                        */
    /*                       Force_k                                                                                          */
    /*  Obs    Element_ID       N          Type                                                                               */
    /*                                                                                                                        */
    /*   1          1          14.43    Tension                                                                               */
    /*   2          2         -28.87    Compression                                                                           */
    /*   3          3         -28.87    Compression                                                                           */
    /*                                                                                                                        */
    /*  Altair SLC                                                                                                            */
    /*                                                                                                                        */
    /*                                 Reaction_k                                                                             */
    /*  Obs    Support    Direction        N                                                                                  */
    /*                                                                                                                        */
    /*   1     Node 1         X             0                                                                                 */
    /*   2     Node 1         Y            25                                                                                 */
    /*   3     Node 2         Y            25                                                                                 */
    /**************************************************************************************************************************/
    /*
    | | ___   __ _
    | |/ _ \ / _` |
    | | (_) | (_| |
    |_|\___/ \__, |
             |___/
    */

    1                                          Altair SLC      18:38 Tuesday, February 24, 2026

    NOTE: Copyright 2002-2025 World Programming, an Altair Company
    NOTE: Altair SLC 2026 (05.26.01.00.000758)
          Licensed to Roger DeAngelis
    NOTE: This session is executing on the X64_WIN11PRO platform and is running in 64 bit mode

    NOTE: AUTOEXEC processing beginning; file is C:\wpsoto\autoexec.sas
    NOTE: AUTOEXEC source line
    1       +  ï»¿ods _all_ close;
               ^
    ERROR: Expected a statement keyword : found "?"
    NOTE: Library workx assigned as follows:
          Engine:        SAS7BDAT
          Physical Name: d:\wpswrkx

    NOTE: Library slchelp assigned as follows:
          Engine:        WPD
          Physical Name: C:\Progra~1\Altair\SLC\2026\sashelp

    NOTE: Library worksas assigned as follows:
          Engine:        SAS7BDAT
          Physical Name: d:\worksas

    NOTE: Library workwpd assigned as follows:
          Engine:        WPD
          Physical Name: d:\workwpd


    LOG:  18:38:57
    NOTE: 1 record was written to file PRINT

    NOTE: The data step took :
          real time : 0.015
          cpu time  : 0.015


    NOTE: AUTOEXEC processing completed

    1          proc delete data=workx.forces_df workx.reactions_df;
    2         run;quit;
    NOTE: Deleting "WORKX.FORCES_DF" (memtype="DATA")
    NOTE: Deleting "WORKX.REACTIONS_DF" (memtype="DATA")
    NOTE: Procedure delete step took :
          real time : 0.000
          cpu time  : 0.000


    3
    4         options validvarname=v7;
    5         options set=PYTHONHOME "D:\py314";
    6         proc python;
    7         submit;
    8         import numpy as np
    9         import pandas as pd
    10        import pyreadstat as ps
    11
    12        #           Classic Warren Truss DEAD LOAD E1, E2 and E3 Reactions
    13        #
    14        #           |---------------------6 Meters----------------------|
    15        #           0                                                   6
    16        #     |-----+---------------------------------------------------+---------------
    17        # Y(m)|                               X                                        | Y(m)
    18        #   6 +                                                                        + 6
    19        #     | 5.196 m                                                                |
    20        #     |  --                        DEAD LOAD                                   |
    21        #     |  |                          Node 3                                     |
    22        #     |  |                             *                                       |
    23        #   5 +  |                            /\                                       + 5
    24        #     |  |                           / |\                                      |
    25        #     |  |                          /  | \                                     |
    26        #     |  |                         /   |  \                                    |
    27        #     |  |                        /    |   \                                   |
    28        #   4 +  |                       / DEAD|50kN\                                  + 4
    29        #     |  |                      /  LOAD|     \                                 |
    30        #     |  |                     /       V      \                                |
    31        #     |  |       E2 -28.87 kN /  5 Metric Tons \                               |
    32        #     |  |                   /                  \ E3 -28.87 kN                 |
    33        #   3 +  |    DEAD LOAD     / Nodes Axis React   \                             + 3
    34        #     |  |    Compression  /  Node1  X   -0.0 kN  \   DEAD LOAD                |
    35        #     |  |    E2 Diagonal /   Node1  Y   25.0 kN   \  Compression              |
    36        #     |  |               /    Node2  Y   25.0 kN    \  E3 Diagonal             |
    37        #     |  |              /                            \  -25/sin(60Â°) =28.87    |
    38        #   2 +  |             /     ID  Force        Type    \                        + 2
    39        #     |  |            /      E1  14.43     Tension     \                       |
    40        #     |  |           /       E2 -28.87 Compression      \                      |
    41        #     |  |          /        E3 -28.87 Compression       \                     |
    42        #     |  |         /                                      \                    |
    43        #   1 +  |        /                                        \                   + 1
    44        #     |  |       /                                          \                  |
    45        #     |  |      /                                            \                 |
    46        #     |  |     /            E1 with DEAD LOAD                 \                |
    47        #     |  |    /     14.43 kN  1.44 metric tons of Tension       \              |
    48        #   0 +  --  *------------------------------------------------- *              + 0
    49        #     |      0                        X                         6              |
    50        #     |      |--------------------6 Meters----------------------|              |
    51        #     |   Node 1                                            Node 2             |
    52        #     |     --       Roller prevents steel buckling?          _  Roller allows |
    53        #     |      \/                                              (_) for expansion |
    54        #     |   PIN                <- r1x = 0 ->                 Roller contraction  |
    55        #     |      |             l                                     |             |
    56        #     |      |                                                   |             |
    57        #     |      V                                                   V             |
    58        #     |   R1Y -Reaction      50 kN split evenly               R2Y -Reaction    |
    59        #     |     25 kN                                               25 kN          |
    60        #     |                                                                        |
    61        #     |------+---------------------------------------------------+-------------|
    62        #            0                        X                          6
    63
    64        def truss_analysis(nodes_df, elements_df, loads_df, E):
    65            """
    66            Analyze a 2D truss using the direct stiffness method
    67
    68            Parameters:
    69            nodes_df: DataFrame with columns 'id', 'x', 'y'
    70            elements_df: DataFrame with columns 'id', 'node_i', 'node_j', 'a'
    71            loads_df: DataFrame with columns 'case', 'node_id', 'fx', 'fy'
    72            E: Young's modulus (kN/mÃ‚Â²)
    73
    74            Returns:
    75            reactions_df: DataFrame with reactions for each support
    76            forces_df: DataFrame with elemental forces
    77            """
    78
    79            nn = len(nodes_df)  # number of nodes
    80            ne = len(elements_df)  # number of elements
    81            ndof = 2 * nn  # total degrees of freedom
    82
    83            # Initialize global stiffness matrix
    84            K = np.zeros((ndof, ndof))
    85
    86            # Assemble global stiffness matrix
    87            for i in range(ne):
    88                # Use .loc with integer index and column name (not .iloc with string)
    89                n1 = int(elements_df.loc[i, 'node_i']) - 1  # zero-based indexing
    90                n2 = int(elements_df.loc[i, 'node_j']) - 1
    91
    92                # Element geometry
    93                dx = nodes_df.loc[n2, 'x'] - nodes_df.loc[n1, 'x']
    94                dy = nodes_df.loc[n2, 'y'] - nodes_df.loc[n1, 'y']
    95                L = np.sqrt(dx**2 + dy**2)
    96                c = dx / L
    97                s = dy / L
    98
    99                # Element stiffness matrix (4x4)
    100               ke = (E * float(elements_df.loc[i, 'a']) / L) * np.array([
    101                   [c**2,  c*s, -c**2, -c*s],
    102                   [c*s,  s**2, -c*s, -s**2],
    103                   [-c**2, -c*s,  c**2,  c*s],
    104                   [-c*s, -s**2,  c*s,  s**2]
    105               ])
    106
    107               # Degrees of freedom for this element
    108               dofs = [2*n1, 2*n1+1, 2*n2, 2*n2+1]  # x1, y1, x2, y2
    109
    110               # Assemble into global matrix
    111               for ii in range(4):
    112                   for jj in range(4):
    113                       K[dofs[ii], dofs[jj]] += ke[ii, jj]
    114
    115           # Boundary conditions
    116           # Node 1: pin (fix x and y) - DOFs 0 and 1
    117           # Node 2: roller (fix y only) - DOF 3
    118           fixed_dofs = [0, 1, 3]  # zero-based: Node1 x, Node1 y, Node2 y
    119           free_dofs = [i for i in range(ndof) if i not in fixed_dofs]
    120
    121           # Extract submatrices
    122           Kff = K[np.ix_(free_dofs, free_dofs)]
    123
    124           # Force vector (use first load case)
    125           F = np.zeros(ndof)
    126           node_idx = int(loads_df.loc[0, 'node_id']) - 1  # zero-based
    127           F[2*node_idx] = float(loads_df.loc[0, 'fx'])      # Fx
    128           F[2*node_idx+1] = float(loads_df.loc[0, 'fy'])    # Fy
    129
    130           # Solve for displacements
    131           Ff = F[free_dofs]
    132           uf = np.linalg.solve(Kff, Ff)
    133
    134           # Full displacement vector
    135           u = np.zeros(ndof)
    136           u[free_dofs] = uf
    137
    138           # Calculate reactions at fixed DOFs
    139           R = K[fixed_dofs, :] @ u - F[fixed_dofs]
    140
    141           # Create reactions DataFrame
    142           reactions_df = pd.DataFrame({
    143               'Support': ['Node 1', 'Node 1', 'Node 2'],
    144               'Direction': ['X', 'Y', 'Y'],
    145               'Reaction_kN': np.round(R, 2)
    146           })
    147
    148           # Calculate member forces
    149           forces = calculate_member_forces(nodes_df, elements_df, E, u)
    150
    151           # Create elemental forces DataFrame
    152           forces_df = pd.DataFrame({
    153               'Element_ID': elements_df['id'].values,
    154               'Force_kN': np.round(forces, 2),
    155               'Type': ['Tension' if f > 0 else 'Compression' for f in forces]
    156           })
    157
    158           return reactions_df, forces_df
    159
    160       def calculate_member_forces(nodes_df, elements_df, E, u):
    161           """Calculate forces in each truss member"""
    162           forces = []
    163
    164           for i in range(len(elements_df)):
    165               n1 = int(elements_df.loc[i, 'node_i']) - 1
    166               n2 = int(elements_df.loc[i, 'node_j']) - 1
    167
    168               # Element geometry
    169               dx = nodes_df.loc[n2, 'x'] - nodes_df.loc[n1, 'x']
    170               dy = nodes_df.loc[n2, 'y'] - nodes_df.loc[n1, 'y']
    171               L = np.sqrt(dx**2 + dy**2)
    172               c = dx / L
    173               s = dy / L
    174
    175               # Displacements at element ends
    176               u1 = u[2*n1]
    177               v1 = u[2*n1+1]
    178               u2 = u[2*n2]
    179               v2 = u[2*n2+1]
    180
    181               # Local displacement (along element axis)
    182               local_disp = (u2 - u1) * c + (v2 - v1) * s
    183
    184               # Force = (EA/L) * local displacement (positive = tension)
    185               force = (E * float(elements_df.loc[i, 'a']) / L) * local_disp
    186
    187               forces.append(force)
    188
    189           return forces
    190
    191       # ============================================
    192       # READ INPUT DATA FROM SAS DATASETS (not hardcoded)
    193       # ============================================
    194
    195       # Read SAS datasets using pyreadstat
    196       nodes_df, meta = ps.read_sas7bdat('d:/wpswrkx/nodes_df.sas7bdat')
    197       elements_df, meta = ps.read_sas7bdat('d:/wpswrkx/elements_df.sas7bdat')
    198       loads_df, meta = ps.read_sas7bdat('d:/wpswrkx/loads_df.sas7bdat')
    199
    200       # Convert column names to lowercase for consistency
    201       nodes_df.columns = nodes_df.columns.str.lower()
    202       elements_df.columns = elements_df.columns.str.lower()
    203       loads_df.columns = loads_df.columns.str.lower()
    204
    205       # Display the data to verify
    206       print("=== INPUT DATA VERIFICATION ===")
    207       print("\nNodes DataFrame:")
    208       print(nodes_df)
    209       print("\nElements DataFrame:")
    210       print(elements_df)
    211       print("\nLoads DataFrame:")
    212       print(loads_df)
    213
    214       # Material property
    215       E = 210e6  # Young's modulus in kPa (kN/mÃ‚Â²)
    216
    217       # ============================================
    218       # RUN ANALYSIS
    219       # ============================================
    220
    221       print("\n=== SIMPLE TRIANGULAR WARREN TRUSS ANALYSIS ===")
    222       print("=== 6m span with equilateral triangle (3 nodes only) ===\n")
    223       print("DEAD LOAD\n")
    224
    225       # Run the analysis
    226       reactions_df, forces_df = truss_analysis(nodes_df, elements_df, loads_df, E)
    227
    228       # Display reactions DataFrame
    229       print("=== REACTIONS [kN] ===")
    230       print(reactions_df.to_string(index=False))
    231
    232       # Display elemental forces DataFrame
    233       print("\n=== ELEMENT FORCES [kN] (Dead Load) ===")
    234       print(forces_df.to_string(index=False))
    235
    236       # Verification
    237       print("\n=== VERIFICATION ===")
    238       # Use .loc with integer index and column name
    239       R1y = float(reactions_df.loc[1, 'Reaction_kN'])  # Node 1 Y reaction
    240       R2y = float(reactions_df.loc[2, 'Reaction_kN'])  # Node 2 Y reaction
    241       R1x = float(reactions_df.loc[0, 'Reaction_kN'])  # Node 1 X reaction
    242
    243       print(f"Vertical force balance: R1y + R2y = {R1y + R2y:.2f} kN (applied = 50.00 kN)")
    244       print(f"Horizontal force balance: R1x = {R1x:.2f} kN (applied Fx = 0 kN)")
    245
    246       # Hand calculation verification
    247       print("\n=== HAND CALCULATION VERIFICATION ===")
    248       span = 6.0
    249       height = 5.196152
    250       P = 50
    251       L_diag = np.sqrt((span/2)**2 + height**2)
    252
    253       E1_hand = P * span / (4 * height)
    254       E2_hand = -P * L_diag / (2 * height)
    255
    256       print(f"Span = {span} m, Height = {height:.3f} m")
    257       print(f"Diagonal length = {L_diag:.2f} m")
    258       print(f"E1 (hand calc): +{E1_hand:.2f} kN (Tension)")
    259       print(f"E2/E3 (hand calc): {E2_hand:.2f} kN (Compression)")
    260
    261       print("\n=== ANALYSIS COMPLETE ===")
    262
    263       # Export DataFrames to Parquet files turn on if imprt fails
    264       # forces_df.to_parquet('d:/wpswrkx/forces_df.parquet', engine='pyarrow')
    265       # reactions_df.to_parquet('d:/wpswrkx/reactions_df.parquet', engine='pyarrow')
    266
    267       # I was surprised that slx imprt worked - need to do more testing
    268       endsubmit;

    NOTE: Submitting statements to Python:


    269       import python=forces_df data=workx.forces_df;
    NOTE: Creating data set 'WORKX.forces_df' from Python data frame 'forces_df'
    NOTE: Data set "WORKX.forces_df" has 3 observation(s) and 3 variable(s)

    270       import python=reactions_df data=workx.reactions_df;
    NOTE: Creating data set 'WORKX.reactions_df' from Python data frame 'reactions_df'
    NOTE: Data set "WORKX.reactions_df" has 3 observation(s) and 3 variable(s)

    271       run;
    NOTE: Procedure python step took :
          real time : 0.931
          cpu time  : 0.046


    272
    273       options validvarname=v7;
    274       proc print data=workx.forces_df;
    275       run;
    NOTE: 3 observations were read from "WORKX.forces_df"
    NOTE: Procedure print step took :
          real time : 0.000
          cpu time  : 0.000


    276       proc print data=workx.reactions_df;
    277       run;
    NOTE: 3 observations were read from "WORKX.reactions_df"
    NOTE: Procedure print step took :
          real time : 0.000
          cpu time  : 0.000


    ERROR: Error printed on page 1

    NOTE: Submitted statements took :
          real time : 1.010
          cpu time  : 0.109

    /*              _
      ___ _ __   __| |
     / _ \ `_ \ / _` |
    |  __/ | | | (_| |
     \___|_| |_|\__,_|

    */
