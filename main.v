module main

fn two_sum(num []int, target int) []int{
	mut seen := map[int]int{}
	for k,v in num{
		println("${k},${v}")
		c := target - v
		if c in x {
			return [seen[c],k]
		}
		seen[v] = k
	}
	return []
}

fn main() {

	nums := [2,7,11,15]
	target := 9
	println(two_sum(nums,target))


	for i in 1..10{
		for j in 1.. i+1 {
			print("${j}*${i}=${i*j}\t")
		}
		println("")
	}
}