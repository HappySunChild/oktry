--!strict
export type Result<T, E> = {
	is_ok: boolean,
	value: T | E,

	ok: (Result<T, E>) -> T?,
	err: (Result<T, E>) -> E?,

	expect: (Result<T, E>, message: string) -> T,
	expect_err: (Result<T, E>, message: string) -> E,

	unwrap: (Result<T, E>) -> T,
}

local class = table.freeze {
	ok = function<T, E>(self: Result<T, E>): T?
		return if self.is_ok then self.value else nil
	end,
	err = function<T, E>(self: Result<T, E>): E?
		return if not self.is_ok then self.value else nil
	end,

	expect = function<T, E>(self: Result<T, E>, message: string): T
		if not self.is_ok then
			error(`{message}: {self.value}`, 2)
		end

		return self.value
	end,
	expect_err = function<T, E>(self: Result<T, E>, message: string): E
		if self.is_ok then
			error(`{message}: {self.value}`, 2)
		end

		return self.value
	end,

	unwrap = function<T, E>(self: Result<T, E>): T
		if not self.is_ok then
			error(self.value, 2)
		end

		return self.value
	end,
}
local METATABLE = table.freeze { __index = class }

local function Result<T, E>(ok: boolean, value: T | E): Result<T, E>
	local new_result: Result<T, E> =
		setmetatable({ is_ok = ok, value = value }, METATABLE) :: any

	return new_result
end

return Result
