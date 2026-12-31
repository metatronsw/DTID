// swift-tools-version: 5.7

import PackageDescription

let package = Package(
	name: "DTID",
	products: [
		.library(name: "DTID", targets: ["DTID"]),
	],
	targets: [
		/// main.swift is the demo of the Xcode command line project
		.target(name: "DTID", path: "DTID", exclude: ["main.swift"]),
	]
)
