function montyHallGUI()
    % Buat figure GUI
    fig = uifigure('Name','Simulasi Monty Hall','Position',[100 100 400 300]);

    % Label & input untuk jumlah pintu
    uilabel(fig,'Text','Jumlah Pintu:','Position',[20 240 100 22]);
    nDoorsField = uieditfield(fig,'numeric','Position',[130 240 100 22],'Value',3);

    % Label & input untuk jumlah simulasi
    uilabel(fig,'Text','Jumlah Simulasi:','Position',[20 200 120 22]);
    nSimField = uieditfield(fig,'numeric','Position',[130 200 100 22],'Value',1000);

    % Dropdown strategi
    uilabel(fig,'Text','Strategi:','Position',[20 160 100 22]);
    strategyDrop = uidropdown(fig, ...
        'Items',{'Stay','Switch'}, ...
        'ItemsData',{1,2}, ...
        'Position',[130 160 100 22]);

    % Tombol jalankan simulasi
    runBtn = uibutton(fig,'push', ...
        'Text','Jalankan Simulasi', ...
        'Position',[130 120 140 30], ...
        'ButtonPushedFcn',@(btn,event) runSimulation());

    % Area untuk menampilkan hasil
    resultArea = uitextarea(fig, ...
        'Position',[20 20 350 80], ...
        'Editable','off');

    % Callback fungsi simulasi
    function runSimulation()
        nDoors = nDoorsField.Value;
        nSim   = nSimField.Value;
        strategy = strategyDrop.Value;

        winCount = 0;

        for i = 1:nSim
            prizeDoor = randi(nDoors);
            userChoice = randi(nDoors);

            availableDoors = setdiff(1:nDoors, [prizeDoor, userChoice]);
            if ~isempty(availableDoors)
                hostOpens = availableDoors(randi(length(availableDoors)));
            end

            if strategy == 2
                possibleChoices = setdiff(1:nDoors, [userChoice, hostOpens]);
                userChoice = possibleChoices(randi(length(possibleChoices)));
            end

            if userChoice == prizeDoor
                winCount = winCount + 1;
            end
        end

        winPercent = (winCount / nSim) * 100;

        % Tampilkan hasil di text area
        resultText = sprintf(['=== Hasil Simulasi ===\n' ...
                              'Jumlah Pintu: %d\n' ...
                              'Jumlah Simulasi: %d\n' ...
                              'Strategi: %s\n' ...
                              'Jumlah Menang: %d\n' ...
                              'Persentase Kemenangan: %.2f%%\n'], ...
                              nDoors, nSim, strategyDrop.Value, winCount, winPercent);

        resultArea.Value = resultText;
    end
end
