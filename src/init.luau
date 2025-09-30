--!strict
local Result = require "@self/Result"

export type Result<T, E> = Result.Result<T, E>

local function try<E, R, A...>(
	f: (A...) -> R,
	err: (string) -> E,
	...: A...
): Result.Result<R, E>
	return Result(xpcall(f, err, ...))
end

return try
