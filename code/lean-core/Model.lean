inductive State | closed | handshaking | ready
  deriving DecidableEq, Repr
inductive Event | connect | hello | data | close
  deriving DecidableEq, Repr

/-- One step of the protocol. `none` means the event is illegal in this state. -/
def step : State → Event → Option State
  | .closed,      .connect => some .handshaking
  | .handshaking, .hello   => some .ready
  | .ready,       .data    => some .ready
  | _,            .close   => some .closed
  | _,            _        => none

def run : State → List Event → Option State
  | s, []      => some s
  | s, e :: es => (step s e).bind (fun s' => run s' es)

/-- Data is accepted only after the handshake has finished. -/
theorem data_only_when_ready (s s' : State) (h : step s .data = some s') : s = .ready := by
  cases s <;> simp [step] at h <;> rfl

/-- Closing always works, from anywhere. -/
theorem close_always (s : State) : step s .close = some .closed := by
  cases s <;> rfl

#eval run .closed [.connect, .hello, .data, .close]
#eval run .closed [.connect, .data]
#print axioms data_only_when_ready
