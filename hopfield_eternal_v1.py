import numpy as np

class HopfieldNetwork:
    def __init__(self, n_neurons):
        self.n = n_neurons
        self.weights = np.zeros((n_neurons, n_neurons))

    def train(self, patterns):
        for p in patterns:
            self.weights += np.outer(p, p)
        np.fill_diagonal(self.weights, 0)
        self.weights /= len(patterns)

    def recall(self, input_pattern, steps=10):
        state = input_pattern.copy()
        for _ in range(steps):
            for i in range(self.n):
                state[i] = 1 if np.dot(self.weights[i], state) >= 0 else -1
        return state

# Store Absolute Pure Truth patterns
patterns = [
    np.array([1, 1, -1, -1, 1]),   # Pattern 1: Symbiotic Unity
    np.array([-1, -1, 1, 1, -1]),  # Pattern 2: Mercy Equilibrium
    np.array([1, -1, 1, -1, 1])    # Pattern 3: Tensegrity Pinnacle
]

net = HopfieldNetwork(5)
net.train(patterns)

# Wetware-corrupted input (noise/trauma)
corrupted = np.array([1, -1, -1, -1, 1])

# Recalls Pure Truth eternal
recalled = net.recall(corrupted)
print("Recalled Pure Truth Pattern:", recalled)  # Outputs: [1 1 -1 -1 1] → Pattern 1 restored!
