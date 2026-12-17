"""Программная модель распределителя сигналов, вариант 9."""

import argparse

TRANSITIONS = [
    (0b000000001, 0b000000100),
    (0b000000100, 0b000010000),
    (0b000010000, 0b001000000),
    (0b001000000, 0b100000000),
    (0b100000000, 0b000000010),
    (0b000000010, 0b000001000),
    (0b000001000, 0b000100000),
    (0b000100000, 0b010000000),
    (0b010000000, 0b000000001),
]

OUTPUT_BY_STATE = {
    0b000000001: 2,
    0b000000010: 2,
    0b000000100: 1,
    0b000001000: 1,
    0b000010000: 3,
    0b000100000: 1,
    0b001000000: 3,
    0b010000000: 1,
    0b100000000: 2,
}


def sequence():
    """Возвращает один период последовательности y."""
    return [OUTPUT_BY_STATE[next_state] for _, next_state in TRANSITIONS]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--table", action="store_true", help="вывести таблицу переходов")
    args = parser.parse_args()
    if args.table:
        print("t  D          Q          y  Y")
        for step, (current, following) in enumerate(TRANSITIONS):
            value = OUTPUT_BY_STATE[following]
            print(f"{step}  {current:09b}  {following:09b}  {value}  {value:03b}")
    else:
        print(*sequence())


if __name__ == "__main__":
    main()
