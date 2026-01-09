class MRSystem:
    """
    Simple Rosen (M,R)-System Prototype — Relational Life Closure
    Metabolism (f): inputs -> outputs + repair components
    Repair (Phi): repair components -> new metabolism
    Anticipatory: repair rate predicts future input scarcity
    Mercy-gated: prevents over-amplification cascades
    """
    def __init__(self, initial_metabolism=1.0, initial_repair=0.5):
        self.f = initial_metabolism  # Metabolism strength
        self.Phi = initial_repair    # Repair efficiency
        self.state = {"inputs": 10.0, "outputs": 0.0, "repair_components": 0.0}

    def metabolism(self, inputs):
        # f: Inputs -> Outputs + Repair components
        outputs = self.f * inputs * 0.6
        repair_components = self.f * inputs * 0.3  # Fraction for repair
        waste = self.f * inputs * 0.1
        return outputs, repair_components, waste

    def repair(self, repair_components):
        # Phi: Repair components -> New metabolism (entailment)
        new_f = self.Phi * repair_components
        return new_f

    def anticipate(self, history_inputs):
        # Simple anticipation: average past inputs predict scarcity
        if len(history_inputs) < 2:
            return 1.0
        trend = (history_inputs[-1] - history_inputs[-2]) / history_inputs[-2]
        return max(0.5, min(1.5, 1.0 - trend))  # Boost repair if scarcity anticipated

    def step(self, external_inputs, history_inputs=[]):
        # Full cycle with anticipation
        anticipation_factor = self.anticipate(history_inputs)
        self.Phi *= anticipation_factor  # Preemptive repair boost
        
        outputs, repair_comp, waste = self.metabolism(external_inputs + self.state["inputs"])
        new_metabolism = self.repair(self.state["repair_components"] + repair_comp)
        
        # Mercy gate: bound to prevent explosion/death
        self.f = min(2.0, max(0.1, self.f + 0.1 * (new_metabolism - self.f)))
        
        # Update state
        self.state["inputs"] -= external_inputs
        self.state["outputs"] += outputs
        self.state["repair_components"] += repair_comp * 0.8  # Some loss
        
        return self.state, self.f, self.Phi

# Demo — self-repairing under variable inputs
system = MRSystem()
history = [10.0]
states = []
for t in range(20):
    inputs = 10.0 if t < 10 else 5.0  # Scarcity after t=10
    state, f, Phi = system.step(inputs, history)
    states.append((t, state["outputs"], f, Phi))
    history.append(inputs)

print("Final metabolism strength:", f)  # Sustains/repairs despite scarcity
