# Install and load the readxl package
install.packages("readxl")
library(readxl)

# Import the first dataset
dataset1 <- read_excel("/Users/luiscalderon/Library/CloudStorage/OneDrive-UniversityofToronto/DATA1.xlsx")

# Import the second dataset
dataset2 <- read_excel("/Users/luiscalderon/Library/CloudStorage/OneDrive-UniversityofToronto/DATA2.xlsx")

# Inspect the first few rows of each dataset
head(dataset1)
head(dataset2)

# Step 1: Prepare your dataset
data2 <- data.frame(
  Year = c(2001:2011),
  Annual_revenue = c(138, 150, 159, 181, 186, 196, 214, 228, 235, 252, 259),
  Total_Annual_Attendance = c(617488, 625503, 627840, 623010, 623325, 623275, 614217, 592622, 540114, 541380, 576659),
  Fan_Cost_Index = c(285.72, 302.28, 323.10, 363.56, 360.46, 363.82, 382.19, 422.74, 445.76, 369.26, 366.64),
  NFL_TV_Contracts = c(550.0000, 550.0000, 550.0000, 550.0000, 550.0000, 747.1875, 747.1875, 747.1875, 747.1875, 747.1875, 637.8125)
)

model2 <- lm(Annual_revenue ~ Total_Annual_Attendance + Fan_Cost_Index + NFL_TV_Contracts, data = data2)
summary(model2)

# Total Annual Attendance vs. Annual Revenue
plot(data2$Total_Annual_Attendance, data2$Annual_revenue, main="Annual Revenue vs. Total Annual Attendance",
     xlab="Total Annual Attendance", ylab="Annual Revenue (in million U.S. dollars)", pch=19)
abline(lm(Annual_revenue ~ Total_Annual_Attendance, data=data2), col="blue")

# Fan Cost Index vs. Annual Revenue
plot(data2$Fan_Cost_Index, data2$Annual_revenue, main="Annual Revenue vs. Fan Cost Index",
     xlab="Fan Cost Index", ylab="Annual Revenue (in million U.S. dollars)", pch=19)
abline(lm(Annual_revenue ~ Fan_Cost_Index, data=data2), col="red")

# NFL TV Contracts vs. Annual Revenue
plot(data2$NFL_TV_Contracts, data2$Annual_revenue, main="Annual Revenue vs. NFL TV Contracts",
     xlab="NFL TV Contracts (millions, annually)", ylab="Annual Revenue (in million U.S. dollars)", pch=19)
abline(lm(Annual_revenue ~ NFL_TV_Contracts, data=data2), col="green")


# Step 1: Prepare your dataset
data2 <- data.frame(
  Year = c(2001:2011),
  Annual_revenue = c(138, 150, 159, 181, 186, 196, 214, 228, 235, 252, 259),
  Total_Annual_Attendance = c(617488, 625503, 627840, 623010, 623325, 623275, 614217, 592622, 540114, 541380, 576659),
  Fan_Cost_Index = c(285.72, 302.28, 323.10, 363.56, 360.46, 363.82, 382.19, 422.74, 445.76, 369.26, 366.64),
  NFL_TV_Contracts = c(550.0000, 550.0000, 550.0000, 550.0000, 550.0000, 747.1875, 747.1875, 747.1875, 747.1875, 747.1875, 637.8125)
)

# Step 2: Perform the regression analysis
model2 <- lm(Annual_revenue ~ Total_Annual_Attendance + Fan_Cost_Index + NFL_TV_Contracts, data = data2)

# Step 3: Extract the regression equation
summary(model2)


