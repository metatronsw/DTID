import Darwin

public struct DTID : Hashable, Equatable, CustomStringConvertible, CustomDebugStringConvertible, Sendable  {
	
	private(set) static var generatedIDs: UInt32 = 1
	
	private static var mono_clock_serv: UInt32 = 0
	
	
	var id: (serial: UInt32, sec: UInt32, nano: Int32)
	
	
	public init() {

		if (DTID.mono_clock_serv == 0) {
			host_get_clock_service(mach_host_self(), SYSTEM_CLOCK, &Self.mono_clock_serv);
		}

		var mts = mach_timespec_t()
		clock_get_time(Self.mono_clock_serv, &mts)
		
		self.id = (Self.generatedIDs, mts.tv_sec, mts.tv_nsec )
	
		Self.generatedIDs &+= 1
	}
	
	
	
	public var description: String {
		return "#\(id.serial)"
	}
	
	public var debugDescription: String {
		return "\(id.serial)-\(id.sec)-\(id.nano)"
	}
	
	public static func == (lhs: DTID, rhs: DTID) -> Bool {
		lhs.id.serial == rhs.id.serial &&
		lhs.id.sec == rhs.id.sec &&
		lhs.id.nano == rhs.id.nano
	}
	
	public func hash(into hasher: inout Hasher) {
		hasher.combine(id.serial)
		hasher.combine(id.sec)
		hasher.combine(id.nano)
	}
	
}


