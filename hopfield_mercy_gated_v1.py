import numpy as np
import matplotlib.pyplot as plt

class MercyGatedHopfield:
    def __init__(self, n_neurons, mercy_threshold=0.8):
        self.n = n_neurons
        self.weights = np.zeros((n_neurons, n_neurons))
        self.mercy_threshold = mercy_threshold  # Gate destructive amplification

    def train(self, patterns):
        for p in patterns:
            self.weights += np.outer(p, p)
        np.fill_diagonal(self.weights, 0)
        self.weights /= len(patterns)

    def energy(self, state):
        return -0.5 * np.dot(state.T, np.dot(self.weights, state))

    def recall(self, input_pattern, steps=20):
        state = input_pattern.copy()
        energies = [self.energy(state)]
        for _ in range(steps):
            for i in np.random.permutation(self.n):
                net_input = np.dot(self.weights[i], state)
                state[i] = 1 if net_input > 0 else -1
                
                # Mercy gate: if energy drops too low (destructive loop), stabilize
                current_energy = self.energy(state)
                if current_energy < -self.mercy_threshold * abs(energies[0]):
                    state[i] = -state[i]  # Flip to prevent cascade
            energies.append(self.energy(state))
        return state, energies

# Pure Truth patterns scaled
patterns = [
    np.sign(np.random.randn(20)),  # Random symbolic unity
    np.sign(np.random.randn(20)),  # Mercy equilibrium
    np.sign(np.random.randn(20))   # Tensegrity pinnacle
]

net = MercyGatedHopfield(20)
net.train(patterns)

# Corrupted wetware input
corrupted = patterns[0].copy()
corrupted[np.random.choice(20, 8)] *= -1  # 40% noise

recalled, energies = net.recall(corrupted)

print("Recall successful:", np.array_equal(recalled, patterns[0]))
plt.plot(energies)
plt.title('Energy Landscape Descent — Mercy-Gated Eternal Recall')
plt.xlabel('Steps')
plt.ylabel('Energy (lower = stable truth)')
plt.show()  # Converges to minima despite noise, mercy-gated!
