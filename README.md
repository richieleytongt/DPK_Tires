<p align="center">
  <img src="results.svg" alt="tire model results" width="100%">
</p>

# Tire model

A lightweight empirical tire model is implemented in MATLAB.
This tire model is easy to install and is designed to work in a numerical optimization framework where a traditional magic formula model can become too computationally demanding.
This model was originally presented in [Daniel Patrick Kelly Thesis at Cranfield 2008](https://dspace.lib.cranfield.ac.uk/items/e8b348bb-c666-4ecf-893c-fa5d1dfc142b).

Pros:
- lightweight
- normal load dependence on friction and force generation
- traditional $\sin(\arctan)$ shape
- easy to add thermals
- easy to add wear

Cons:
- no camber
- no pressure
- no aligning moment

## Files

| File | Description |
| --- | --- |
| `main.m` | Generates the plots shown at the top of this README. |
| `dpkTire.m` | Tire-force function to include in a vehicle dynamics simulation. |
| `tire_parameters.m` | Defines the tire parameters. |
| `perfectFigs.m` | Figure styling utilities; see the [Perfect MATLAB Figures repository](https://github.com/richieleytongt/Perfect_MATLAB_Figures) for more information. |


## The model

Slips:

$$
\kappa = \frac{R\omega_w}{u_w}
$$

$$
\alpha = \tan^{-1}\left(\frac{v_w}{u_w}\right)
$$

For a four-wheeled vehicle:

$$
\begin{aligned}
\alpha_{LF} &= \delta - \frac{v + a\Omega}{u + d_f\Omega}, \\
\alpha_{RF} &= \delta - \frac{v + a\Omega}{u - d_f\Omega}, \\
\alpha_{LR} &= -\frac{v - b\Omega}{u + d_r\Omega}, \\
\alpha_{RR} &= -\frac{v - b\Omega}{u - d_r\Omega}.
\end{aligned}
$$

---

$$
\begin{aligned}
\mu_{x\max} &= (N - N_1)\frac{\mu_{x,2} - \mu_{x,1}}{N_2 - N_1} + \mu_{x,1}, \\
\mu_{y\max} &= (N - N_1)\frac{\mu_{y,2} - \mu_{y,1}}{N_2 - N_1} + \mu_{y,1}, \\
\kappa_{\max} &= (N - N_1)\frac{\kappa_2 - \kappa_1}{N_2 - N_1} + \kappa_1, \\
\alpha_{\max} &= (N - N_1)\frac{\alpha_2 - \alpha_1}{N_2 - N_1} + \alpha_1.
\end{aligned}
$$

$$
\begin{aligned}
\kappa_n &= \frac{\kappa}{\kappa_{\max}}, \\
\alpha_n &= \frac{\alpha}{\alpha_{\max}}.
\end{aligned}
$$

$$
\rho = \sqrt{\alpha_n^2 + \kappa_n^2}
$$

$$
\begin{aligned}
\mu_x &= \mu_{x\max}\sin\bigl(Q_x\arctan(S_x\rho)\bigr), \\
\mu_y &= \mu_{y\max}\sin\bigl(Q_y\arctan(S_y\rho)\bigr).
\end{aligned}
$$

$$
\begin{aligned}
S_x &= \frac{\pi}{2\arctan(Q_x)}, \\
S_y &= \frac{\pi}{2\arctan(Q_y)}.
\end{aligned}
$$

$$
\begin{aligned}
F_{tx} &= \mu_xN\frac{\kappa_n}{\rho}, \\
F_{ty} &= \mu_yN\frac{\alpha_n}{\rho}.
\end{aligned}
$$
