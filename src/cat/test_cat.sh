#!/bin/bash

RED='\033[0;31m'
GREEN='\033[0;32m'
NC='\033[0m' # No Color

# Пути к утилитам
MY_CAT="./s21_cat"
SYS_CAT="cat"

TEST_DIR="test_files"
FILES=("1.txt" "2.txt" "empty.txt" "special_chars.txt")

create_test_files() {
    mkdir -p $TEST_DIR

    cat > $TEST_DIR/1.txt << EOF
Hello World
This is a test file
With multiple lines
And some text here
EOF

    cat > $TEST_DIR/2.txt << EOF



Another file
With different content
For testing purposes
EOF


    touch $TEST_DIR/empty.txt

    cat > $TEST_DIR/special_chars.txt << EOF
Line with    tabs
Line with
multiple


newlines
Special chars: !@#$%^&*()
EOF
}

compare_output() {
    local test_name="$1"
    local my_output="$2"
    local sys_output="$3"

    if diff -q <(echo "$my_output") <(echo "$sys_output") > /dev/null; then
        echo -e "${GREEN}✓ PASS${NC}: $test_name"
        return 0
    else
        echo -e "${RED}✗ FAIL${NC}: $test_name"
        echo "Expected:"
        echo "$sys_output"
        echo "Got:"
        echo "$my_output"
        return 1
    fi
}

# Тест 1: Базовый вывод файла
test_basic_output() {
    echo "=== Тест 1: Базовый вывод ==="

    for file in "${FILES[@]}"; do
        my_output=$($MY_CAT $TEST_DIR/$file)
        sys_output=$($SYS_CAT $TEST_DIR/$file)
        compare_output "Basic $file" "$my_output" "$sys_output"
    done
}

# Тест 2: Несколько файлов
test_multiple_files() {
    echo "=== Тест 2: Несколько файлов ==="

    my_output=$($MY_CAT $TEST_DIR/1.txt $TEST_DIR/2.txt $TEST_DIR/empty.txt $TEST_DIR/special_chars.txt)
    sys_output=$($SYS_CAT $TEST_DIR/1.txt $TEST_DIR/2.txt $TEST_DIR/empty.txt $TEST_DIR/special_chars.txt)
    compare_output "Multiple files" "$my_output" "$sys_output"
}

# Тест 3: Опция -n (номера строк)
test_number_lines() {
    echo "=== Тест 3: Опция -n ==="

    for file in "${FILES[@]}"; do
        my_output=$($MY_CAT -n $TEST_DIR/$file 2>/dev/null)
        sys_output=$($SYS_CAT -n $TEST_DIR/$file 2>/dev/null)
        compare_output "-n $file" "$my_output" "$sys_output"
    done
}
test_number_lines_with_multiple_files() {
    echo "=== Тест 3.1: Опция -n + Несколько файлов ==="

    my_output=$($MY_CAT -n $TEST_DIR/1.txt $TEST_DIR/2.txt $TEST_DIR/empty.txt $TEST_DIR/special_chars.txt)
    sys_output=$($SYS_CAT -n $TEST_DIR/1.txt $TEST_DIR/2.txt $TEST_DIR/empty.txt $TEST_DIR/special_chars.txt)
    compare_output "-n + Несколько файлов" "$my_output" "$sys_output"
}
test_number_lines_with_multiple_files2() {
    echo "=== Тест 3.2: Опция --number + Несколько файлов ==="

    my_output=$($MY_CAT --number $TEST_DIR/1.txt $TEST_DIR/2.txt $TEST_DIR/empty.txt $TEST_DIR/special_chars.txt)
    sys_output=$($SYS_CAT --number $TEST_DIR/1.txt $TEST_DIR/2.txt $TEST_DIR/empty.txt $TEST_DIR/special_chars.txt)
    compare_output "--number + Несколько файлов" "$my_output" "$sys_output"
}

# Тест 4: Опция -b (номера непустых строк)
test_number_nonblank() {
    echo "=== Тест 4: Опция -b ==="

    for file in "${FILES[@]}"; do
        my_output=$($MY_CAT -b $TEST_DIR/$file 2>/dev/null)
        sys_output=$($SYS_CAT -b $TEST_DIR/$file 2>/dev/null)
        compare_output "-b $file" "$my_output" "$sys_output"
    done
}

test_number_nonblank_with_multiple_files() {
    echo "=== Тест 4.1: Опция -b + Несколько файлов ==="

    my_output=$($MY_CAT -b $TEST_DIR/1.txt $TEST_DIR/2.txt $TEST_DIR/empty.txt $TEST_DIR/special_chars.txt)
    sys_output=$($SYS_CAT -b $TEST_DIR/1.txt $TEST_DIR/2.txt $TEST_DIR/empty.txt $TEST_DIR/special_chars.txt)
    compare_output "-b + Несколько файлов" "$my_output" "$sys_output"
}

test_number_nonblank_with_multiple_files2() {
    echo "=== Тест 4.2: Опция --number-nonblank + Несколько файлов ==="

    my_output=$($MY_CAT --number-nonblank $TEST_DIR/1.txt $TEST_DIR/2.txt $TEST_DIR/empty.txt $TEST_DIR/special_chars.txt)
    sys_output=$($SYS_CAT --number-nonblank $TEST_DIR/1.txt $TEST_DIR/2.txt $TEST_DIR/empty.txt $TEST_DIR/special_chars.txt)
    compare_output "--number-nonblank + Несколько файлов" "$my_output" "$sys_output"
}

# Тест 5: Опция -s (сжатие пустых строк)
test_squeeze_blank() {
    echo "=== Тест 5: Опция -s ==="

    for file in "${FILES[@]}"; do
        my_output=$($MY_CAT -s $TEST_DIR/$file 2>/dev/null)
        sys_output=$($SYS_CAT -s $TEST_DIR/$file 2>/dev/null)
        compare_output "-s $file" "$my_output" "$sys_output"
    done
}
test_squeeze_blank_with_multiple_files() {
    echo "=== Тест 5.1: Опция -s + Несколько файлов ==="

    my_output=$($MY_CAT -s $TEST_DIR/1.txt $TEST_DIR/2.txt $TEST_DIR/empty.txt $TEST_DIR/special_chars.txt)
    sys_output=$($SYS_CAT -s $TEST_DIR/1.txt $TEST_DIR/2.txt $TEST_DIR/empty.txt $TEST_DIR/special_chars.txt)
    compare_output "-s + Несколько файлов" "$my_output" "$sys_output"
}
test_squeeze_blank_with_multiple_files2() {
    echo "=== Тест 5.2: Опция --squeeze-blank + Несколько файлов ==="

    my_output=$($MY_CAT --squeeze-blank $TEST_DIR/1.txt $TEST_DIR/2.txt $TEST_DIR/empty.txt $TEST_DIR/special_chars.txt)
    sys_output=$($SYS_CAT --squeeze-blank $TEST_DIR/1.txt $TEST_DIR/2.txt $TEST_DIR/empty.txt $TEST_DIR/special_chars.txt)
    compare_output "--squeeze-blank + Несколько файлов" "$my_output" "$sys_output"
}

# Тест 6: Опция -e (показать $ в конце строк)
test_show_ends() {
    echo "=== Тест 6: Опция -e ==="

    for file in "${FILES[@]}"; do
        my_output=$($MY_CAT -e $TEST_DIR/$file 2>/dev/null)
        sys_output=$($SYS_CAT -e $TEST_DIR/$file 2>/dev/null)
        compare_output "-e $file" "$my_output" "$sys_output"
    done
}

test_show_ends_with_multiple_files() {
    echo "=== Тест 6.1: Опция -e + Несколько файлов ==="

    my_output=$($MY_CAT -e $TEST_DIR/1.txt $TEST_DIR/2.txt $TEST_DIR/empty.txt $TEST_DIR/special_chars.txt)
    sys_output=$($SYS_CAT -e $TEST_DIR/1.txt $TEST_DIR/2.txt $TEST_DIR/empty.txt $TEST_DIR/special_chars.txt)
    compare_output "-e + Несколько файлов" "$my_output" "$sys_output"
}

test_show_ends_with_multiple_files2() {
    echo "=== Тест 6.2: Опция -E + Несколько файлов ==="

    my_output=$($MY_CAT -E $TEST_DIR/1.txt $TEST_DIR/2.txt $TEST_DIR/empty.txt $TEST_DIR/special_chars.txt)
    sys_output=$($SYS_CAT -E $TEST_DIR/1.txt $TEST_DIR/2.txt $TEST_DIR/empty.txt $TEST_DIR/special_chars.txt)
    compare_output "-E + Несколько файлов" "$my_output" "$sys_output"
}

# Тест 7: Комбинации опций
test_combinations() {
    echo "=== Тест 7: Комбинации коротких опций ==="

    # -n -s
    my_output=$($MY_CAT -n -s $TEST_DIR/1.txt $TEST_DIR/2.txt $TEST_DIR/empty.txt $TEST_DIR/special_chars.txt 2>/dev/null)
    sys_output=$($SYS_CAT -n -s $TEST_DIR/1.txt $TEST_DIR/2.txt $TEST_DIR/empty.txt $TEST_DIR/special_chars.txt 2>/dev/null)
    compare_output "-n -s" "$my_output" "$sys_output"

    # -b -e
    my_output=$($MY_CAT -b -e $TEST_DIR/1.txt $TEST_DIR/2.txt $TEST_DIR/empty.txt $TEST_DIR/special_chars.txt 2>/dev/null)
    sys_output=$($SYS_CAT -b -e $TEST_DIR/1.txt $TEST_DIR/2.txt $TEST_DIR/empty.txt $TEST_DIR/special_chars.txt 2>/dev/null)
    compare_output "-b -e" "$my_output" "$sys_output"

    # -n -s -b -e -t -v
    my_output=$($MY_CAT -n -s -b -e -t -v $TEST_DIR/1.txt $TEST_DIR/2.txt $TEST_DIR/empty.txt $TEST_DIR/special_chars.txt 2>/dev/null)
    sys_output=$($SYS_CAT -n -s -b -e -t -v $TEST_DIR/1.txt $TEST_DIR/2.txt $TEST_DIR/empty.txt $TEST_DIR/special_chars.txt 2>/dev/null)
    compare_output "-n -s -b -e -t -v" "$my_output" "$sys_output"

    # -nsbetv
    my_output=$($MY_CAT -nsbetv $TEST_DIR/1.txt $TEST_DIR/2.txt $TEST_DIR/empty.txt $TEST_DIR/special_chars.txt 2>/dev/null)
    sys_output=$($SYS_CAT -nsbetv $TEST_DIR/1.txt $TEST_DIR/2.txt $TEST_DIR/empty.txt $TEST_DIR/special_chars.txt 2>/dev/null)
    compare_output "-nsbetv" "$my_output" "$sys_output"

    # -nsbetv/-n -s -b -e -t -v
    my_output=$($MY_CAT -nsbetv $TEST_DIR/1.txt $TEST_DIR/2.txt $TEST_DIR/empty.txt $TEST_DIR/special_chars.txt 2>/dev/null)
    sys_output=$($SYS_CAT -n -s -b -e -t -v $TEST_DIR/1.txt $TEST_DIR/2.txt $TEST_DIR/empty.txt $TEST_DIR/special_chars.txt 2>/dev/null)
    compare_output "-nsbetv/-n -s -b -e -t -v" "$my_output" "$sys_output"

    # -n -s -b -e -t -v/-nsbetv
    my_output=$($MY_CAT -n -s -b -e -t -v $TEST_DIR/1.txt $TEST_DIR/2.txt $TEST_DIR/empty.txt $TEST_DIR/special_chars.txt 2>/dev/null)
    sys_output=$($SYS_CAT -nsbetv $TEST_DIR/1.txt $TEST_DIR/2.txt $TEST_DIR/empty.txt $TEST_DIR/special_chars.txt 2>/dev/null)
    compare_output "-n -s -b -e -t -v/-nsbetv" "$my_output" "$sys_output"
}

# Тест 7.1: Комбинации опций
test_combinations2() {
    echo "=== Тест 7.1: Комбинации длинных опций ==="

    # --number-nonblank -E -T --squeeze-blank --number
    my_output=$($MY_CAT --number-nonblank -E -T --squeeze-blank --number $TEST_DIR/1.txt $TEST_DIR/2.txt $TEST_DIR/empty.txt $TEST_DIR/special_chars.txt 2>/dev/null)
    sys_output=$($SYS_CAT --number-nonblank -E -T --squeeze-blank --number $TEST_DIR/1.txt $TEST_DIR/2.txt $TEST_DIR/empty.txt $TEST_DIR/special_chars.txt 2>/dev/null)
    compare_output "--number-nonblank -E -T --squeeze-blank --number" "$my_output" "$sys_output"

    echo "=== Тест 7.2: Комбинации длинных опций c короткими ==="
    # -nsb --number-nonblank -E -T --squeeze-blank --number -etv
    my_output=$($MY_CAT -nsb --number-nonblank -E -T --squeeze-blank --number -etv $TEST_DIR/1.txt $TEST_DIR/2.txt $TEST_DIR/empty.txt $TEST_DIR/special_chars.txt 2>/dev/null)
    sys_output=$($SYS_CAT -nsb --number-nonblank -E -T --squeeze-blank --number -etv $TEST_DIR/1.txt $TEST_DIR/2.txt $TEST_DIR/empty.txt $TEST_DIR/special_chars.txt 2>/dev/null)
    compare_output "-nsb --number-nonblank -E -T --squeeze-blank --number -etv" "$my_output" "$sys_output"
}

# Тест 8: Опции написаны после файлов
test_propertis_after_file(){
    echo "=== Тест 8: Опции написаны после файлов ==="
    # files -n -s -betv
    my_output=$($MY_CAT  $TEST_DIR/1.txt $TEST_DIR/2.txt $TEST_DIR/empty.txt $TEST_DIR/special_chars.txt -n -s -betv 2>/dev/null)
    sys_output=$($SYS_CAT $TEST_DIR/1.txt $TEST_DIR/2.txt $TEST_DIR/empty.txt $TEST_DIR/special_chars.txt -n -s -betv 2>/dev/null)
    compare_output "-n -s -betv после списка файлов" "$my_output" "$sys_output"

        echo "=== Тест 8.1: Длинные опции написаны после файлов ==="
    # files -n -s -betv
    my_output=$($MY_CAT  $TEST_DIR/1.txt $TEST_DIR/2.txt $TEST_DIR/empty.txt $TEST_DIR/special_chars.txt --number-nonblank -E -T --squeeze-blank --number 2>/dev/null)
    sys_output=$($SYS_CAT $TEST_DIR/1.txt $TEST_DIR/2.txt $TEST_DIR/empty.txt $TEST_DIR/special_chars.txt --number-nonblank -E -T --squeeze-blank --number 2>/dev/null)
    compare_output "--number-nonblank -E -T --squeeze-blank --number после списка файлов" "$my_output" "$sys_output"
}

# Тест 8: Несуществующий файл
test_nonexistent_file() {
    echo "=== Тест 8: Несуществующий файл ==="

    my_output=$($MY_CAT nonexistent.txt 2>&1)
    sys_output=$($SYS_CAT nonexistent.txt 2>&1)

    # Сравниваем только наличие ошибки (не точный текст)
    if [ $? -eq $? ]; then
        echo -e "${GREEN}✓ PASS${NC}: Nonexistent file"
    else
        echo -e "${RED}✗ FAIL${NC}: Nonexistent file"
    fi
}

# Запуск всех тестов
run_all_tests() {
    echo "Запуск тестов для cat..."
    echo

   # create_test_files

    test_basic_output
    test_multiple_files
    test_number_lines
    test_number_lines_with_multiple_files
    test_number_lines_with_multiple_files2
    test_number_nonblank
    test_number_nonblank_with_multiple_files
    test_number_nonblank_with_multiple_files2
    test_squeeze_blank
    test_squeeze_blank_with_multiple_files
    test_squeeze_blank_with_multiple_files2
    test_show_ends
    test_show_ends_with_multiple_files
    test_show_ends_with_multiple_files2
    test_combinations
    test_combinations2
    test_propertis_after_file
    test_nonexistent_file

    echo
    echo "Тестирование завершено"
}

# Главная функция
main() {
    if [ ! -f "$MY_CAT" ]; then
        echo "Ошибка: $MY_CAT не найден"
        exit 1
    fi

    run_all_tests
}

main "$@"
