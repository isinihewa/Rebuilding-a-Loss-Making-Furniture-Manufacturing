###########Effect of Experience
# Salary range
R <- seq(0, 100000, by = 500)

# Model A parameters
Ev <- 185
Ec <- 7000

# Base productivity
w <- (Ev * R) / (140 * Ec)

# Fixed factors
Fm <- 0.9

Fq <- 0.95

# Experience factors
Fe_trainee <- 0.6
Fe_semi    <- 0.8
Fe_skilled <- 1.0

# Adjusted productivity
w_trainee <- w * Fe_trainee * Fm *  Fq
w_semi    <- w * Fe_semi    * Fm *  Fq
w_skilled <- w * Fe_skilled * Fm *  Fq

# Plot
plot(R, w_trainee, type="l", lwd=2, col="red",
     xlab="Salary (R)",
     ylab="Adjusted Productivity (dm³/hour)",
     main="Adjusted Productivity vs Salary\n(Effect of Experience)")

lines(R, w_semi,    lwd=2, col="blue")
lines(R, w_skilled, lwd=2, col="darkgreen")

legend("topleft",
       legend=c("Trainee", "Semi-skilled", "Skilled"),
       col=c("red", "blue", "darkgreen"),
       lwd=2, bty="n")

#####################
# Machine efficiency factors
Fm_poor <- 0.8
Fm_avg  <- 0.9
Fm_good <- 1.0

# Fixed factors
Fe <- 0.9
Fq <- 0.95

# Adjusted productivity
w_poor <- w * Fe * Fm_poor *  Fq
w_avg  <- w * Fe * Fm_avg  *  Fq
w_good <- w * Fe * Fm_good *  Fq

plot(R, w_poor, type="l", lwd=2, col="brown",
     xlab="Salary (R)",
     ylab="Adjusted Productivity (dm³/hour)",
     main="Adjusted Productivity vs Salary\n(Effect of Machine Condition)")

lines(R, w_avg,  lwd=2, col="orange")
lines(R, w_good, lwd=2, col="darkgreen")

legend("topleft",
       legend=c("Poor Machine", "Average Machine", "Good Machine"),
       col=c("brown", "orange", "darkgreen"),
       lwd=2, bty="n")


############## Effect of Material Quality Factor
# Salary range
R <- seq(0, 100000, by = 500)

# Base model parameters
Ev <- 185
Ec <- 7000

# Base productivity
w <- (Ev * R) / (140 * Ec)

# Fixed adjustment factors
Fe <- 0.9   # experience
Fm <- 0.9   # machine

# Material quality factors
Fq_poor <- 0.85
Fq_avg  <- 0.95
Fq_good <- 1.05

# Adjusted productivity
w_poor <- w * Fe * Fm  * Fq_poor
w_avg  <- w * Fe * Fm  * Fq_avg
w_good <- w * Fe * Fm  * Fq_good

# Plot
plot(R, w_poor,
     type = "l",
     lwd = 2,
     col = "red",
     xlab = "Salary (R)",
     ylab = "Adjusted Productivity (dm³/hour)",
     main = "Adjusted Productivity vs Salary\n(Effect of Material Quality Factor)")

lines(R, w_avg,  lwd = 2, col = "blue")
lines(R, w_good, lwd = 2, col = "darkgreen")

# Legend
legend("topleft",
       legend = c("Poor Material (Fq = 0.85)",
                  "Average Material (Fq = 0.95)",
                  "Good Material (Fq = 1.05)"),
       col = c("red", "blue", "darkgreen"),
       lwd = 2,
       bty = "n")

##########################
# Age range
age <- seq(18, 60, by = 1)

# Optimal age and curvature
A_star <- 38
k <- 0.0015

# Age adjustment factor
F_age <- 1 - k * (age - A_star)^2
F_age[F_age < 0] <- 0

# Plot
plot(age, F_age, type="l", lwd=2, col="purple",
     xlab="Age (years)",
     ylab="Age Adjustment Factor",
     main="Age-Based Productivity Factor")

abline(v = A_star, lty = 2, col="gray40")
points(A_star, max(F_age), pch=19, col="red")

text(A_star, max(F_age), "Optimal Age", pos=4)



