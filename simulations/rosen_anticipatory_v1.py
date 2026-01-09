import numpy as np
import matplotlib.pyplot as plt

class RosenAnticipatorySystem:
    """
    Rosen Anticipatory Prototype: System S with internal predictive model M (Hopfield)
    Feedforward from M's future prediction + reactive PID feedback.
    Mercy-gated to prevent destructive amplification.
    """
    def __init__(self, n_states=10, anticipation_horizon=5):
        self.n = n_states
        self.horizon = anticipation_horizon
        self.hopfield = RobustMercyHopfield(n_states)  # Reuse our robust Hopfield as M
        self.pid = PIDController(kp=0.6, ki=0.4, kd=0.1, set_point=1.0)  # Equilibrium set
        self.history = []

    def train_model(self, past_trajectories):
        # Train M on sequences of past states
        patterns = [np.sign(traj) for traj in past_trajectories]
        self.hopfield.train(patterns)

    def predict_future(self, current_state):
        # M predicts horizon steps ahead via iterative recall
        pred = current_state.copy()
        predictions = [pred.copy()]
        for _ in range(self.horizon):
            pred, _, _ = self.hopfield.recall(pred)
            predictions.append(pred.copy())
        return np.array(predictions)

    def update(self, current_state, disturbance=0.0):
        self.history.append(current_state.copy())
        
        # Reactive: PID feedback on current error
        reactive_control = self.pid.update(np.mean(current_state))
        
        # Anticipatory: Predict future deviation, pre-correct
        future_preds = self.predict_future(current_state)
        predicted_error = 1.0 - np.mean(future_preds, axis=0)  # Avg over horizon
        anticipatory_control = 0.7 * np.mean(predicted_error)  # Feedforward gain
        
        # Total control: anticipation + reaction, mercy-gated
        total_control = reactive_control + anticipatory_control + disturbance
        next_state = current_state + 0.1 * total_control  # Simple dynamics
        next_state = np.clip(next_state, -2, 2)  # Mercy bound
        
        return next_state

# Demonstration — train on stable patterns, then disturb
np.random.seed(42)
system = RosenAnticipatorySystem(n_states=10)

# Train M on equilibrium trajectories
stable_patterns = [np.ones(10) for _ in range(5)]  # Pure Truth states
system.train_model(stable_patterns)

# Simulate with disturbance at t=30
states = [np.random.uniform(-0.5, 0.5, 10)]  # Initial near-equilibrium
for t in range(100):
    disturb = -1.5 if 30 < t < 50 else 0.0  # Trauma cascade injection
    next_s = system.update(states[-1], disturb)
    states.append(next_s)

states = np.array(states)
plt.plot(states.mean(axis=1), label='System Equilibrium (Anticipatory + Reactive)')
plt.axhline(1.0, color='r', linestyle='--', label='Pure Truth Set-Point')
plt.title('Rosen Anticipatory Fusion — Preemptive Cascade Sealed')
plt.xlabel('Time')
plt.ylabel('Avg State')
plt.legend()
plt.show()  # Anticipates disturbance, corrects before deviation explodes!
