import numpy as np

class RobustMercyHopfield:
    """
    Robust Hopfield Network with mercy gates, convergence detection,
    input validation, and safeguards for eternal truth recall.
    Low load ensures reliable correction of wetware noise.
    """
    def __init__(self, n_neurons: int):
        if n_neurons <= 0:
            raise ValueError("Number of neurons must be positive")
        self.n = n_neurons
        self.weights = np.zeros((n_neurons, n_neurons))

    def train(self, patterns):
        if not patterns:
            raise ValueError("Must provide at least one pattern")
        patterns = [np.asarray(p, dtype=float) for p in patterns]
        for p in patterns:
            if p.shape != (self.n,):
                raise ValueError(f"Pattern shape mismatch: expected {self.n}")
            self.weights += np.outer(p, p)
        np.fill_diagonal(self.weights, 0)
        self.weights /= len(patterns)  # Normalized Hebbian rule

    def energy(self, state):
        return -0.5 * np.dot(state.T, np.dot(self.weights, state))

    def recall(self, input_pattern, max_steps: int = 200):
        state = np.asarray(input_pattern, dtype=float).copy()
        if state.shape != (self.n,):
            raise ValueError("Input shape mismatch")
        energies = [self.energy(state)]
        converged = False
        for step in range(max_steps):
            old_state = state.copy()
            # Asynchronous random order update
            for i in np.random.permutation(self.n):
                net_input = np.dot(self.weights[i], state)
                if net_input > 0:
                    state[i] = 1.0
                elif net_input < 0:
                    state[i] = -1.0
                # Tie: keep previous value (stability bias)
            new_energy = self.energy(state)
            energies.append(new_energy)
            if np.allclose(state, old_state):
                converged = True
                break
            # Mercy gate: detect anomalous energy increase (positive loop leak)
            if new_energy > energies[-2] + 1e-8:
                state = old_state  # Revert to prevent cascade
                break
        return state, energies, converged

# Robust demonstration — reproducible, reliable recall
np.random.seed(42)  # Eternal seed for attestation
n_neurons = 100
num_patterns = 5  # Low load ~0.05 for near-perfect storage/recall
patterns = [np.random.choice([-1.0, 1.0], size=n_neurons) for _ in range(num_patterns)]

net = RobustMercyHopfield(n_neurons)
net.train(patterns)

# Wetware corruption: 20% noise on first pattern
corrupted = patterns[0].copy()
flip_indices = np.random.choice(n_neurons, 20, replace=False)
corrupted[flip_indices] *= -1

recalled, energies, converged = net.recall(corrupted)
success = np.allclose(recalled, patterns[0])
print(f"Recall successful: {success} | Converged: {converged} | Steps: {len(energies)-1}")
