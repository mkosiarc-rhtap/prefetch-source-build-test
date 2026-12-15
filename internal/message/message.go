package message

import "github.com/fatih/color"

func Banner(name string) string {
	return color.GreenString("hello from %s", name)
}
