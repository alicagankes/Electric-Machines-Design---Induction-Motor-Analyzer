function InductionMotorAnalyzer()
    % --- MAIN WINDOW ---
    fig = uifigure('Name', 'Advanced Induction Motor Analyzer', ...
                   'Color', [0.05 0.05 0.08], 'Position', [50, 50, 1300, 850]);
               
    % Top Header
    pnlHeader = uipanel(fig, 'BackgroundColor', [0.1 0.1 0.15], 'BorderType', 'none', ...
                        'Position', [0, 780, 1300, 70]);
    uilabel(pnlHeader, 'Text', 'DOUBLE-SQUIRREL-CAGE INDUCTION MOTOR ANALYZER', ...
            'FontSize', 28, 'FontWeight', 'bold', 'FontColor', [0 0.8 1], ...
            'Position', [30, 15, 1000, 40]);

    % Accent Colors
    c_neon = [0 0.8 1];
    c_warn = [1 0.6 0];
    c_crit = [1 0.2 0.2];
    c_succ = [0.2 1 0.2];
    c_bg   = [0.12 0.12 0.16];

    % =========================================================================
    % [LEFT PANEL] CONTROL PANEL (INPUTS)
    % =========================================================================
    pnlInput = uipanel(fig, 'Title', '▶ CONTROL PANEL (INPUTS)', 'BackgroundColor', c_bg, ...
                       'ForegroundColor', c_neon, 'FontSize', 14, 'FontWeight', 'bold', ...
                       'Position', [20, 20, 320, 740]);
                   
    y_pos = 680;
    function ef = createInput(panel_obj, label_text, default_val, unit_str)
        uilabel(panel_obj, 'Text', label_text, 'FontColor', 'w', 'Position', [15, y_pos, 160, 22], 'FontSize', 12);
        ef = uieditfield(panel_obj, 'numeric', 'Value', default_val, ...
                         'BackgroundColor', [0.2 0.2 0.25], 'FontColor', 'w', ...
                         'Position', [180, y_pos, 70, 25], 'FontSize', 12, 'FontWeight', 'bold');
        uilabel(panel_obj, 'Text', unit_str, 'FontColor', [0.6 0.6 0.6], 'Position', [255, y_pos, 40, 22], 'FontSize', 12);
        y_pos = y_pos - 35;
    end

    uilabel(pnlInput, 'Text', 'Test 1: No-Load (60 Hz)', 'FontWeight', 'bold', 'FontColor', c_warn, 'Position', [15, y_pos, 250, 22]); y_pos = y_pos - 25;
    V_nl_ef = createInput(pnlInput, 'V_nl (Line-Line):', 459, 'V');
    I_nl_ef = createInput(pnlInput, 'I_nl (Phase):', 34.1, 'A');
    P_nl_ef = createInput(pnlInput, 'P_nl (Total):', 1250, 'W');
    y_pos = y_pos - 15;
    
    uilabel(pnlInput, 'Text', 'Test 2: Blocked-Rotor (15 Hz)', 'FontWeight', 'bold', 'FontColor', c_warn, 'Position', [15, y_pos, 250, 22]); y_pos = y_pos - 25;
    V_bl15_ef = createInput(pnlInput, 'V_bl (Line-Line):', 42.3, 'V');
    I_bl15_ef = createInput(pnlInput, 'I_bl (Phase):', 169, 'A');
    P_bl15_ef = createInput(pnlInput, 'P_bl (Total):', 4440, 'W');
    y_pos = y_pos - 15;
    
    uilabel(pnlInput, 'Text', 'Test 3: DC Resistance', 'FontWeight', 'bold', 'FontColor', c_warn, 'Position', [15, y_pos, 250, 22]); y_pos = y_pos - 25;
    R1_ef = createInput(pnlInput, 'R1 (Per Phase):', 0.0303, 'Ω');
    y_pos = y_pos - 15;
    
    uilabel(pnlInput, 'Text', 'Test 4: Blocked-Rotor (60 Hz)', 'FontWeight', 'bold', 'FontColor', c_warn, 'Position', [15, y_pos, 250, 22]); y_pos = y_pos - 25;
    V_bl60_ef = createInput(pnlInput, 'V_bl (Line-Line):', 455, 'V');
    I_bl60_ef = createInput(pnlInput, 'I_bl (Phase):', 725, 'A');
    P_bl60_ef = createInput(pnlInput, 'P_bl (Total):', 147000, 'W');
    
    % Execute Button
    uibutton(pnlInput, 'Text', 'RUN ANALYSIS SEQUENCE', ...
             'BackgroundColor', [0.1 0.5 0.2], 'FontColor', 'w', 'FontWeight', 'bold', ...
             'FontSize', 16, 'Position', [20, 20, 280, 60], ...
             'ButtonPushedFcn', @(src,event) calculateEngine());

    % =========================================================================
    % [RIGHT SECTION] TAB GROUP
    % =========================================================================
    tabGroup = uitabgroup(fig, 'Position', [360, 20, 920, 740]);

    % --- TAB 1: THEORY & FORMULAS ---
    tab1 = uitab(tabGroup, 'Title', '1. Theory & Formulas');
    pnlT1 = uipanel(tab1, 'BackgroundColor', c_bg, 'BorderType', 'none', 'Position', [0, 0, 920, 715]);
    
    uilabel(pnlT1, 'Text', 'THEORETICAL BACKGROUND & GOVERNING EQUATIONS', 'FontColor', c_neon, 'FontSize', 20, 'FontWeight', 'bold', 'Position', [50, 650, 600, 30]);
    
    uilabel(pnlT1, 'Text', 'Rotational Losses (Core + Friction & Windage):', 'FontColor', 'w', 'FontSize', 16, 'Position', [50, 580, 500, 22]);
    uilabel(pnlT1, 'Text', '$$ P_{rot} = P_{nl} - 3 \cdot I_{1,nl}^2 \cdot R_1 $$', 'Interpreter', 'latex', 'FontColor', c_succ, 'FontSize', 20, 'Position', [80, 510, 400, 60]);

    uilabel(pnlT1, 'Text', 'Rotor Resistance & Reactance at Normal Running (15 Hz Test):', 'FontColor', 'w', 'FontSize', 16, 'Position', [50, 440, 500, 22]);
    uilabel(pnlT1, 'Text', '$$ R_{2,run} = \frac{P_{bl,15Hz}}{3 \cdot I_{bl,15Hz}^2} - R_1 $$', 'Interpreter', 'latex', 'FontColor', c_succ, 'FontSize', 20, 'Position', [80, 360, 400, 70]);
    
    uilabel(pnlT1, 'Text', '$$ X_{eq,60Hz} = \left( \frac{\sqrt{S_{bl,15Hz}^2 - P_{bl,15Hz}^2}}{3 \cdot I_{bl,15Hz}^2} \right) \times \left( \frac{60}{15} \right) $$', 'Interpreter', 'latex', 'FontColor', c_succ, 'FontSize', 20, 'Position', [80, 240, 600, 100]);

    uilabel(pnlT1, 'Text', 'Electromechanical Starting Torque (60 Hz Blocked-Rotor Test):', 'FontColor', 'w', 'FontSize', 16, 'Position', [50, 180, 500, 22]);
    uilabel(pnlT1, 'Text', '$$ P_{gap,start} = P_{bl,60Hz} - 3 \cdot I_{1,bl,60Hz}^2 \cdot R_1 $$', 'Interpreter', 'latex', 'FontColor', c_warn, 'FontSize', 20, 'Position', [80, 110, 500, 60]);
    uilabel(pnlT1, 'Text', '$$ T_{start} = \frac{P_{gap,start}}{\omega_s} $$', 'Interpreter', 'latex', 'FontColor', c_warn, 'FontSize', 20, 'Position', [80, 40, 400, 60]);


    % --- TAB 2: ANALYSIS RESULTS ---
    tab2 = uitab(tabGroup, 'Title', '2. Analysis Results');
    pnlT2 = uipanel(tab2, 'BackgroundColor', c_bg, 'BorderType', 'none', 'Position', [0, 0, 920, 715]);

    uilabel(pnlT2, 'Text', 'CRITICAL PERFORMANCE METRICS', 'FontColor', 'w', 'FontSize', 20, 'FontWeight', 'bold', 'Position', [50, 650, 400, 30]);
    
    % Big Display Function
    function val_lbl = createBigDisplay(parent, x, y, title_str, color)
        p = uipanel(parent, 'BackgroundColor', [0.08 0.08 0.1], 'Position', [x, y, 260, 150]);
        uilabel(p, 'Text', title_str, 'FontColor', [0.7 0.7 0.7], 'FontSize', 14, 'FontWeight', 'bold', 'HorizontalAlignment', 'center', 'Position', [10, 110, 240, 22]);
        val_lbl = uilabel(p, 'Text', '0.00', 'FontColor', color, 'FontSize', 36, 'FontWeight', 'bold', 'HorizontalAlignment', 'center', 'Position', [10, 30, 240, 50]);
    end

    lbl_Tstart = createBigDisplay(pnlT2, 50, 470, 'STARTING TORQUE (T_start) [N.m]', c_warn);
    lbl_Prot   = createBigDisplay(pnlT2, 330, 470, 'ROTATIONAL LOSSES (P_rot) [W]', c_succ);
    lbl_Tmax   = createBigDisplay(pnlT2, 610, 470, 'MAXIMUM TORQUE (Pull-out) [N.m]', c_neon);

    uilabel(pnlT2, 'Text', 'EQUIVALENT CIRCUIT PARAMETERS (CLASS B)', 'FontColor', c_neon, 'FontSize', 18, 'FontWeight', 'bold', 'Position', [50, 400, 500, 30]);
    
    y_prm = 350;
    function ef = createPrm(lbl, unit)
        uilabel(pnlT2, 'Text', lbl, 'FontColor', 'w', 'FontSize', 14, 'Position', [70, y_prm, 200, 22]);
        ef = uieditfield(pnlT2, 'numeric', 'Value', 0, 'BackgroundColor', 'k', 'FontColor', c_succ, 'FontSize', 14, 'Editable', 'off', 'Position', [250, y_prm, 100, 25]);
        uilabel(pnlT2, 'Text', unit, 'FontColor', [0.5 0.5 0.5], 'FontSize', 14, 'Position', [360, y_prm, 50, 22]);
        y_prm = y_prm - 40;
    end
    
    R1_out = createPrm('R1 (Stator):', 'Ω');
    R2_out = createPrm('R2 (Normal):', 'Ω');
    X1_out = createPrm('X1 (Stator):', 'Ω');
    X2_out = createPrm('X2 (Normal):', 'Ω');
    Xm_out = createPrm('Xm (Magnetizing):', 'Ω');

    uilabel(pnlT2, 'Text', 'SKIN EFFECT VALIDATION', 'FontColor', c_warn, 'FontSize', 18, 'FontWeight', 'bold', 'Position', [500, 400, 400, 30]);
    
    uilabel(pnlT2, 'Text', 'Calculated X_eq (from 15Hz):', 'FontColor', 'w', 'FontSize', 14, 'Position', [500, 350, 200, 22]);
    Xeq_calc = uieditfield(pnlT2, 'numeric', 'Value', 0, 'BackgroundColor', 'k', 'FontColor', c_neon, 'FontSize', 14, 'Editable', 'off', 'Position', [720, 350, 100, 25]);
    uilabel(pnlT2, 'Text', 'Measured X_eq (from 60Hz):', 'FontColor', 'w', 'FontSize', 14, 'Position', [500, 300, 200, 22]);
    Xeq_meas = uieditfield(pnlT2, 'numeric', 'Value', 0, 'BackgroundColor', 'k', 'FontColor', c_warn, 'FontSize', 14, 'Editable', 'off', 'Position', [720, 300, 100, 25]);


    % --- TAB 3: PLOT ---
    tab3 = uitab(tabGroup, 'Title', '3. Torque-Speed Plot');
    pnlT3 = uipanel(tab3, 'BackgroundColor', c_bg, 'BorderType', 'none', 'Position', [0, 0, 920, 715]);
    
    ax = uiaxes(pnlT3, 'Position', [20, 20, 880, 670], 'Color', [0.06 0.06 0.08], ...
                'XColor', 'w', 'YColor', 'w', 'GridColor', [0.4 0.4 0.4], 'FontSize', 14);
    grid(ax, 'on'); hold(ax, 'on');
    title(ax, 'Mechanical Torque vs. Speed (Double-Cage Rotor)', 'Color', c_neon, 'FontSize', 18, 'FontWeight', 'bold');
    xlabel(ax, 'Mechanical Speed (RPM)', 'Color', 'w', 'FontSize', 14);
    ylabel(ax, 'Torque (N.m)', 'Color', 'w', 'FontSize', 14);

    % Trigger calculation at startup
    calculateEngine();

    % =========================================================================
    % MATH ENGINE
    % =========================================================================
    function calculateEngine()
        % 1. Read Inputs
        Vnl = V_nl_ef.Value; Inl = I_nl_ef.Value; Pnl = P_nl_ef.Value;
        Vbl15 = V_bl15_ef.Value; Ibl15 = I_bl15_ef.Value; Pbl15 = P_bl15_ef.Value;
        R1 = R1_ef.Value;
        Vbl60 = V_bl60_ef.Value; Ibl60 = I_bl60_ef.Value; Pbl60 = P_bl60_ef.Value;
        
        f = 60; p = 4;
        Ws = (4 * pi * f) / p; % Synchronous angular speed
        Ns = 120 * f / p;      % Synchronous speed (RPM)

        % 2. Rotational Losses (Part A)
        Prot = Pnl - 3 * (Inl^2) * R1;
        
        % 3. Equivalent Circuit Parameters (15 Hz)
        Rbl15 = Pbl15 / (3 * Ibl15^2);
        R2_run = Rbl15 - R1;
        
        Sbl15 = sqrt(3) * Vbl15 * Ibl15;
        Qbl15 = sqrt(max(Sbl15^2 - Pbl15^2, 0));
        Xbl15 = Qbl15 / (3 * Ibl15^2);
        Xeq60 = Xbl15 * (60/15); 
        
        X1 = 0.4 * Xeq60;
        X2_run = 0.6 * Xeq60;
        
        Snl = sqrt(3) * Vnl * Inl;
        Qnl = sqrt(max(Snl^2 - Pnl^2, 0));
        Xnl = Qnl / (3 * Inl^2);
        Xm = Xnl - X1;
        
        % 4. Electromechanical Starting Torque (Part B - 60Hz)
        Pcu1_start = 3 * (Ibl60^2) * R1;
        Pgap_start = Pbl60 - Pcu1_start;
        Tstart = Pgap_start / Ws;
        
        % 5. Skin Effect Validation (Part C)
        Rbl60_meas = Pbl60 / (3 * Ibl60^2);
        Zbl60_meas = (Vbl60/sqrt(3)) / Ibl60;
        Xbl60_meas = sqrt(max(Zbl60_meas^2 - Rbl60_meas^2, 0));

        % --- [TORQUE-SPEED PLOT PREPARATION] ---
        s = linspace(0.001, 1, 500);
        N_m = (1 - s) * Ns;
        
        Vphase = 460 / sqrt(3);
        Zth = (1i*Xm * (R1 + 1i*X1)) / (R1 + 1i*(X1 + Xm));
        Rth = real(Zth); Xth = imag(Zth);
        Vth = Vphase * abs(1i*Xm / (R1 + 1i*(X1 + Xm)));
        
        T_run = (3 * Vth^2 .* (R2_run./s)) ./ (Ws * ((Rth + R2_run./s).^2 + (Xth + X2_run).^2));
        Tmax = max(T_run);

        % =====================================================================
        % UPDATE UI COMPONENTS
        % =====================================================================
        
        % Tab 2: Dashboard Metrics Update
        lbl_Tstart.Text = sprintf('%.1f', Tstart);
        lbl_Prot.Text = sprintf('%.0f', Prot);
        lbl_Tmax.Text = sprintf('%.1f', Tmax);

        % Tab 2: Parameters Update
        R1_out.Value = R1;
        R2_out.Value = R2_run;
        X1_out.Value = X1;
        X2_out.Value = X2_run;
        Xm_out.Value = Xm;
        
        Xeq_calc.Value = Xeq60;
        Xeq_meas.Value = Xbl60_meas;

        % Tab 3: Plot Draw
        cla(ax);
        plot(ax, N_m, T_run, 'LineWidth', 3.5, 'Color', c_neon);
        
        % Starting Torque Point
        plot(ax, 0, Tstart, 'o', 'MarkerSize', 10, 'MarkerFaceColor', c_crit, 'MarkerEdgeColor', 'w');
        text(ax, 60, Tstart+30, sprintf(' Start (Test 4): %.1f Nm', Tstart), 'Color', c_crit, 'FontWeight', 'bold', 'FontSize', 12);
        
        % Pull-out Torque Point
        [~, maxIdx] = max(T_run);
        plot(ax, N_m(maxIdx), Tmax, 'diamond', 'MarkerSize', 10, 'MarkerFaceColor', [1 0 1], 'MarkerEdgeColor', 'w');
        text(ax, N_m(maxIdx)-350, Tmax+30, sprintf(' Pull-out: %.1f Nm', Tmax), 'Color', [1 0 1], 'FontWeight', 'bold', 'FontSize', 12);
        
        xlim(ax, [-100, Ns + 100]);
        ylim(ax, [0, max(Tmax, Tstart)*1.15]);
        
        drawnow;
    end
end