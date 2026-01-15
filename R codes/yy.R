# Example values
Ev <- 185               # Base productivity
Fe <- 0.6              # Worker efficiency
Fm <- 0.9               # Machine efficiency
Fq <- 0.65              # Material quality factor


# Adjusted productivity calculation
# Salary range
R <- seq(0, 100000, by = 500)

# Model A parameters
Ev <- 185
Ec <- 7000

# Base productivity
w <- (Ev * R) / (140 * Ec)
Adjusted_Productivity1 <- (w * Fe * Fm * Fq)

Ec1 <- 7100
Ec2 <- 12700

w1 <- (Ev * R) / (140 * Ec1)
Adjusted_Productivity2 <- (w1 * Fe * Fm * Fq)

w2 <- (Ev * R) / (140 * Ec2)
Adjusted_Productivity3 <- (w2 * Fe * Fm * Fq)
# Plot

plot(R, Adjusted_Productivity1, type = "l", col = "blue", lwd = 2,
     xlab = "Salary (Rs)", ylab = "Adjusted Productivity",
     main = "Salary vs Adjusted Productivity")
lines(R, Adjusted_Productivity2, col="red", lwd=2)
lines(R,Adjusted_Productivity3, col="green", lwd=2)

legend("topleft",
       legend=c("Machine", "Assembling", "Finishing"),
       col=c("blue", "red", "green"),
       lwd=2, bty="n")


