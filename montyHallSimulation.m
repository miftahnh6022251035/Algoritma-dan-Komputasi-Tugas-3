function montyHallSimulation()

    clc;
    disp('=== Simulasi Monty Hall Game ===');
    
    % Input dari user
    nDoors = input('Masukkan jumlah pintu: ');
    nSim = input('Masukkan jumlah simulasi: ');
    disp('Pilih strategi: ');
    disp('1. Stay (tetap pada pilihan awal)');
    disp('2. Switch (berpindah setelah host buka pintu)');
    strategy = input('Masukkan pilihan (1 atau 2): ');
    
    % Variabel hitung kemenangan
    winCount = 0;
    
    % Loop simulasi
    for i = 1:nSim
        % Letakkan hadiah di salah satu pintu
        prizeDoor = randi(nDoors);
        
        % User memilih salah satu pintu secara acak
        userChoice = randi(nDoors);
        
        % Host membuka satu pintu kosong (selain prizeDoor & userChoice)
        availableDoors = setdiff(1:nDoors, [prizeDoor, userChoice]);
        if ~isempty(availableDoors)
            hostOpens = availableDoors(randi(length(availableDoors)));
        end
        
        % Jika strategi = switch
        if strategy == 2
            % User beralih ke pintu lain yang belum dibuka
            possibleChoices = setdiff(1:nDoors, [userChoice, hostOpens]);
            userChoice = possibleChoices(randi(length(possibleChoices)));
        end
        
        % Cek kemenangan
        if userChoice == prizeDoor
            winCount = winCount + 1;
        end
    end
    
    % Hitung persentase kemenangan
    winPercent = (winCount / nSim) * 100;
    
    % Tampilkan hasil
    fprintf('\n=== Hasil Simulasi ===\n');
    fprintf('Jumlah Pintu: %d\n', nDoors);
    fprintf('Jumlah Simulasi: %d\n', nSim);
    if strategy == 1
        fprintf('Strategi: Stay (Tetap pada pilihan awal)\n');
    else
        fprintf('Strategi: Switch (Berpindah setelah host buka pintu)\n');
    end
    fprintf('Jumlah Menang: %d\n', winCount);
    fprintf('Persentase Kemenangan: %.2f%%\n', winPercent);
end
