# ----------------------------
# Common settings
# ----------------------------
R_values <- seq(0, 100000, by = 500)
R_points <- c(20000, 50000)

par(mfrow = c(1, 3),     # 1 row, 3 columns
    mar = c(4, 4, 3, 1)) # margins

# ============================
# MODEL A
# ============================
Ev <- 185
Ec_machine <- 7000
Ec_assembling <- 7200
Ec_finishing <- 12700

w_machine    <- (Ev * R_values) / (140 * Ec_machine)
w_assembling <- (Ev * R_values) / (140 * Ec_assembling)
w_finishing  <- (Ev * R_values) / (140 * Ec_finishing)

w_machine_pts    <- (Ev * R_points) / (140 * Ec_machine)
w_assembling_pts <- (Ev * R_points) / (140 * Ec_assembling)
w_finishing_pts  <- (Ev * R_points) / (140 * Ec_finishing)

plot(R_values, w_machine, type="l", lwd=2, col="blue",
     main="MODEL A",
     xlab="Salary (R)", ylab="Volume per Hour (dm³/hour)")

lines(R_values, w_assembling, col="red", lwd=2)
lines(R_values, w_finishing, col="green", lwd=2)

abline(v = R_points, lty=2)
points(R_points, w_machine_pts, col="blue", pch=19)
points(R_points, w_assembling_pts, col="red", pch=19)
points(R_points, w_finishing_pts, col="green", pch=19)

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

w_machine    <- (Ev * R_values) / (140 * Ec_machine)
w_assembling <- (Ev * R_values) / (140 * Ec_assembling)
w_finishing  <- (Ev * R_values) / (140 * Ec_finishing)

plot(R_values, w_machine, type="l", col="blue", lwd=2,
     main="MODEL B",
     xlab="Salary (R)", ylab="Volume per Hour (dm³/hour)")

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

w_machine    <- (Ev * R_values) / (140 * Ec_machine)
w_assembling <- (Ev * R_values) / (140 * Ec_assembling)
w_finishing  <- (Ev * R_values) / (140 * Ec_finishing)

plot(R_values, w_machine, type="l", col="blue", lwd=2,
     main="MODEL C",
     xlab="Salary (R)", ylab="Volume per Hour (dm³/hour)")

lines(R_values, w_assembling, col="red", lwd=2)
lines(R_values, w_finishing, col="green", lwd=2)

legend("topleft",
       legend=c("Machine", "Assembling", "Finishing"),
       col=c("blue", "red", "green"),
       lwd=2, bty="n")

# ----------------------------
# COMMON TITLE (TOP)
# ----------------------------
mtext("Volume per HOUR vs Salary for Models A, B and C",
      side = 3, outer = TRUE, line = 1.5, cex = 1.3)

# Reset layout
par(mfrow = c(1,1))

