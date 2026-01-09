export type ISink = {
	Print: (self: any, message: string) -> (),
	Warn: (self: any, message: string) -> (),
	Error: (self: any, message: string) -> (),
}

return {
	"Print",
	"Warn",
	"Error"
}