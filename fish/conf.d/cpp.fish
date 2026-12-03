function cpp
    if test -z "$argv[1]"
        echo "Using: cpp <path/to/.cpp>"
        return 1
    end

    set -l src $argv[1]
    set -l out (basename $src .cpp)

    while true
        g++ -std=c++17 -Wall -O2 $src -o $out
        or begin
            echo "Compilation failed"
            return 1
        end

        echo "Successfully compiled"

        while true
            ./$out

            echo ""
            echo "[1] Rebuild & run   [2] Run again   [3] Exit   (Enter = run again)"
            read -l choice
            or return 0

            switch "$choice"
                case 1
                    break
                case 3
                    return 0
                case '*'
                    continue
            end
        end
    end
end
