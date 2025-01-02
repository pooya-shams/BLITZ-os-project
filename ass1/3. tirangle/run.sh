#!/usr/bin/env bash

kpl Triangle
asm Triangle.s
lddd Triangle.o System.o Runtime.o -o Triangle
blitz -g Triangle

