library(lpSolve)

# Objective: maximize total units
obj <- c(29888, 11657, 9255)   # maximize x1 + x2 + x3

# Constraints matrix: rows = constraints, cols = x1,x2,x3
# 1-3: timber constraints, 4: budget constraint 
con_mat <- rbind(
  c(185.04,    0,      0),    # 185.04 x1 <= 100
  c(0,      77.66,     0),    # 77.66 x2 <= 200
  c(0,         0,   55.79),   # 55.79 x3 <= 50
  c(80152, 28420, 24819)      # budget constraint
)

# Directions and RHS
dir <- c("<=", "<=", "<=", "<=")
# here this means resource usage cannot exceed available amounts.

rhs <- c(100, 200, 50,  # timber RHSs (just example values)
         500000)       # budget (here we got just an example)

# then we're going to solve the linear programming model.
# Solve (maximize)
sol <- lp("max", obj, con_mat, dir, rhs, compute.sens = TRUE)

# Output
sol$status       # 0 = success

sol$objval       # objective value
# here this tells how many total units can be produced.

sol$solution     # x1, x2, x3
# here these tell how many chairs, tables, and cupboards to produce.

sol$duals        # shadow prices
# here these explain which constraints are binding and how valuable one extra unit of a resource is.

# 1. Chair Timber (161.5218)
# This constraint is binding and limits the objective. 
# Adding 1 more unit of chair timber increases the objective by about 161.5.

# 2. Table Timber (150.1030)
# This is also a binding constraint. 
# An extra unit of table timber increases the objective by about 150.1.

# 3. Cupboard Timber (165.8899)
# This is the tightest and most valuable resource. 
# Increasing cupboard timber by 1 unit increases the objective by about 165.9.

# 4. Budget Constraint (0.0000)
# This constraint is not limiting production. 
# Increasing the budget does not change the objective value.

# 5. Reduced Costs (x1, x2, x3 = 0)
# All reduced costs are zero, meaning all products appear in the optimal solution. 
# No product is excluded due to constraints.
