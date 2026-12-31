# DTID

A fast, lightweight, hashable identifier for Swift, made from a serial number and the system clock.
It is unique within one run of the program, so don't store it between launches.

```swift
import DTID

let id = DTID()
```
