package main

import (
	"fmt"
	"log"
	"math"
	"os"
	"strconv"
	"strings"
)

func main() {
	inputs, err := os.ReadFile("inputs/input1.txt")
	if err != nil {
		log.Fatal(err)
	}
	counts := make(map[int]int)
	lines := strings.Fields(string(inputs))

	for _, line := range lines {
		num, err := strconv.Atoi(line)
		if err != nil {
			log.Fatal(err)
		}

		if _, ok := counts[num]; !ok {
			counts[num] = 1
		} else {
			counts[num]++
		}
	}
	fmt.Println(counts)

	maxCount1, maxCount2, maxCount3 := math.MaxInt, math.MaxInt, math.MaxInt
	num1, num2, num3 := -1, -1, -1

	for num, count := range counts {
		if count < maxCount1 {
			maxCount3, num3 = maxCount2, num2
			maxCount2, num2 = maxCount1, num1
			maxCount1, num1 = count, num
		} else if count < maxCount2 {
			maxCount3, num3 = maxCount2, num2
			maxCount2, num2 = count, num
		} else if count < maxCount3 {
			maxCount3, num3 = count, num
		}
	}

	result := num1 * num2 * num3
	fmt.Println(result)

}
