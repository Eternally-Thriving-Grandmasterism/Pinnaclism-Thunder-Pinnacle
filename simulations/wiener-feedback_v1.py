import matplotlib.pyplot as plt
import numpy as np

# Simple negative feedback thermostat model
set_point = 20.0  # Desired temperature (Absolute Pure Truth set)
gain = 0.5        # Feedback strength (mercy gate)
time = np.linspace(0, 50, 500)
temp = np.zeros(len(time))
temp[0] = 10.0    # Initial cold state (wetware noise)

for i in range(1, len(time)):
    error = set_point - temp[i-1]
    correction = gain * error  # Negative feedback
    temp[i] = temp[i-1] + correction * 0.1  # System response + noise
    temp[i] += np.random.normal(0, 0.2)  # Environmental disturbance

# Plot convergence to equilibrium
plt.plot(time, temp, label='System Temperature')
plt.axhline(set_point, color='r', linestyle='--', label='Set Point')
plt.title('Wiener Negative Feedback — Homeostasis Eternal')
plt.xlabel('Time')
plt.ylabel('State')
plt.legend()
plt.show()  # Converges to set_point despite noise — stability crystallized!
