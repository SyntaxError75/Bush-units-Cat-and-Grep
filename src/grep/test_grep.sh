#!/bin/bash

# Паттерн для тестирования
PATTERNS=("error" "hi")
FILE="test.txt"
FLAGS=("e" "i" "v" "c" "l" "n")

# Счетчики для успешных и неуспешных тестов
SUCCESS_COUNT=0
FAIL_COUNT=0

run_test() {
    local pattern=$1
    local flag=$2
    local test_id=$(date +%s%N)

    local original_file="/tmp/grep_orig_${test_id}.txt"
    local my_file="/tmp/grep_my_${test_id}.txt"

    #используем -- чтобы отделить опции от шаблонов/файлов
    grep -$flag -e "$pattern" -- "$FILE" 2>&1 > "$original_file"
    ./s21_grep -$flag -e "$pattern" -- "$FILE" 2>&1 > "$my_file"

    if cmp -s "$original_file" "$my_file"; then
        echo "✅ s21_grep -$flag -e \"$pattern\" $FILE:  ACCEPTED"
        SUCCESS_COUNT=$((SUCCESS_COUNT + 1))
    else
        echo "❌ grep -$flag -e \"$pattern\" $FILE:  FAILED"
        echo "Original: $(cat "$original_file")"
        echo "My: $(cat "$my_file")"
        FAIL_COUNT=$((FAIL_COUNT + 1))
    fi

    rm -f "$original_file" "$my_file"
    echo "______________________________"
    echo ""
}

# Проверяем существование файла
if [ ! -f "$FILE" ]; then
    echo "Error: File $FILE does not exist"
    exit 1
fi

# Проверяем существование исполняемого файла
if [ ! -f "s21_grep" ]; then
    echo "Error: Executable file s21_grep does not exist"
    exit 1
fi

# Тестирование для каждого паттерна и одного флага
for pattern in "${PATTERNS[@]}"; do
    for flag in "${FLAGS[@]}"; do
        run_test "$pattern" "$flag"
    done
done

# Тестирование для каждой комбинации из двух флагов
for (( i=0; i<${#FLAGS[@]}; i++ )); do
    for (( j=i+1; j<${#FLAGS[@]}; j++ )); do
        combined_flags="${FLAGS[i]}${FLAGS[j]}"
        for pattern in "${PATTERNS[@]}"; do
            run_test "$pattern" "$combined_flags"
        done
    done
done

# Тестирование для каждой комбинации из трех флагов
for (( i=0; i<${#FLAGS[@]}; i++ )); do
    for (( j=i+1; j<${#FLAGS[@]}; j++ )); do
        for (( k=j+1; k<${#FLAGS[@]}; k++ )); do
            combined_flags="${FLAGS[i]}${FLAGS[j]}${FLAGS[k]}"
            for pattern in "${PATTERNS[@]}"; do
                run_test "$pattern" "$combined_flags"
            done
        done
    done
done

# Тестирование для каждой комбинации из четырех флагов
for (( i=0; i<${#FLAGS[@]}; i++ )); do
    for (( j=i+1; j<${#FLAGS[@]}; j++ )); do
        for (( k=j+1; k<${#FLAGS[@]}; k++ )); do
            for (( l=k+1; l<${#FLAGS[@]}; l++ )); do
                combined_flags="${FLAGS[i]}${FLAGS[j]}${FLAGS[k]}${FLAGS[l]}"
                for pattern in "${PATTERNS[@]}"; do
                    run_test "$pattern" "$combined_flags"
                done
            done
        done
    done
done

# Тестирование для каждой комбинации из пяти флагов (все флаги)
combined_flags="${FLAGS[0]}${FLAGS[1]}${FLAGS[2]}${FLAGS[3]}${FLAGS[4]}"
for pattern in "${PATTERNS[@]}"; do
    run_test "$pattern" "$combined_flags"
done

# Вывод результатов тестирования
echo "Tests completed."
echo "Successful tests: $SUCCESS_COUNT"
echo "Failed tests: $FAIL_COUNT"
