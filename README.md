# oktry
Rust-like results for Luau

If you're already pretty familiar with Rust's [`Results`](https://doc.rust-lang.org/std/result/enum.Result.html), then you pretty much already know how to use them. (No there isn't a '?' operator)

## Usage Example
```luau
local oktry = require "path/to/oktry"

local function fallible(value: boolean)
	if value == true then
		error "'value' can't be true!"
	end

	return value
end

local function handle_fallible(err: string)
	return "got 'true' parameter"
end

local res =
	oktry(fallible, handle_fallible, true) :: oktry.Result<boolean, string>

-- this will error, fallible errors when `true` is passed
-- expect will throw an error in the called thread if the Result is not ok.
local value = res:expect "Expected result to be ok"

print(value)
```