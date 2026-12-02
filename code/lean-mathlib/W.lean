import ProofWidgets.Component.HtmlDisplay
open ProofWidgets Jsx

inductive State | closed | handshaking | ready
  deriving DecidableEq, Repr

def State.label : State → String
  | .closed => "closed" | .handshaking => "handshaking" | .ready => "ready"

/-- One box, green if it is the current state. -/
def box (current s : State) (x : String) : ProofWidgets.Html :=
  jsx%{<g>
    <rect x={x} y="10" width="110" height="40" rx="6"
          fill={if s = current then "#7fc97f" else "#dddddd"} stroke="#333333" />
    <text x={x} y="35" dx="12">{.text s.label}</text>
  </g>}

/-- The three states in a row. -/
def diagram (current : State) : ProofWidgets.Html :=
  jsx%{<svg xmlns="http://www.w3.org/2000/svg" width="400" height="60">
    {box current .closed "10"}
    {box current .handshaking "140"}
    {box current .ready "270"}
  </svg>}

#html diagram .handshaking
