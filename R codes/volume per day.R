# ----------------------------
# Common settings
# ----------------------------
R_values <- seq(0, 100000, by = 500)

par(mfrow = c(1, 3),
    mar = c(4, 4, 3, 1),   # inner margins
    oma = c(0, 0, 4, 0))   # outer margin for main title

# ============================
# MODEL A
# ============================
Ev <- 185
Ec_machine <- 7000
Ec_assembling <- 7200
Ec_finishing <- 12700

w_machine    <- (7 * Ev * R_values) / (140 * Ec_machine)
w_assembling <- (7 * Ev * R_values) / (140 * Ec_assembling)
w_finishing  <- (7 * Ev * R_values) / (140 * Ec_finishing)

plot(R_values, w_machine, type="l", col="blue", lwd=2,
     main="Model A",
     xlab="Salary (R)",
     ylab="Volume per Day (dm³/day)")

lines(R_values, w_assembling, col="red", lwd=2)
lines(R_values, w_finishing, col="green", lwd=2)

legend("topleft",
       legend=c("Machine", "Assembling", "Finishing"),
       col=c("blue", "red", "green"),
       lwd=2, bty="n")

# ============================
# MODEL B
# ============================
Ev <- 78
Ec_machine <- 3000
Ec_assembling <- 2000
Ec_finishing <- 4500

w_machine    <- (7 * Ev * R_values) / (140 * Ec_machine)
w_assembling <- (7 * Ev * R_values) / (140 * Ec_assembling)
w_finishing  <- (7 * Ev * R_values) / (140 * Ec_finishing)

plot(R_values, w_machine, type="l", col="blue", lwd=2,
     main="Model B",
     xlab="Salary (R)",
     ylab="Volume per Day (dm³/day)")

lines(R_values, w_assembling, col="red", lwd=2)
lines(R_values, w_finishing, col="green", lwd=2)

legend("topleft",
       legend=c("Machine", "Assembling", "Finishing"),
       col=c("blue", "red", "green"),
       lwd=2, bty="n")

# ============================
# MODEL C
# ============================
Ev <- 56
Ec_machine <- 4500
Ec_assembling <- 4000
Ec_finishing <- 3500

w_machine    <- (7 * Ev * R_values) / (140 * Ec_machine)
w_assembling <- (7 * Ev * R_values) / (140 * Ec_assembling)
w_finishing  <- (7 * Ev * R_values) / (140 * Ec_finishing)

plot(R_values, w_machine, type="l", col="blue", lwd=2,
     main="Model C",
     xlab="Salary (R)",
     ylab="Volume per Day (dm³/day)")

lines(R_values, w_assembling, col="red", lwd=2)
lines(R_values, w_finishing, col="green", lwd=2)

legend("topleft",
       legend=c("Machine", "Assembling", "Finishing"),
       col=c("blue", "red", "green"),
       lwd=2, bty="n")

# ----------------------------
# COMMON TITLE (TOP)
# ----------------------------
mtext("Volume per Day vs Salary for Models A, B and C",
      side = 3, outer = TRUE, line = 1.5, cex = 1.3)

# Reset layout
par(mfrow = c(1,1))

