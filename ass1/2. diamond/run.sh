#!/usr/bin/env bash

kpl Diamond
asm Diamond.s
lddd Diamond.o System.o Runtime.o -o Diamond
blitz -g Diamond

