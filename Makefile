.PHONY: generate build run clean

generate:
	go generate ./...

build: generate
	go build -o bin/ebpf-intro ./cmd/ebpf-intro

run: build
	sudo ./bin/ebpf-intro

clean:
	rm -rf bin/ internal/probe/bpf_bpf*