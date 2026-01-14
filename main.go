package main

import (
	"fmt"
	"net/http"
)

func main() {

	// 静态页面服务
	http.Handle("/", http.FileServer(http.Dir("./static")))

	fmt.Println("Server started at http://localhost:80")
	http.ListenAndServe(":80", nil)
}
