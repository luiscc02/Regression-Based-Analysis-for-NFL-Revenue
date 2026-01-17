# Install and load the readxl package
install.packages("readxl")
library(readxl)

# Import the first dataset
dataset1 <- read_excel("/Users/luiscalderon/Library/CloudStorage/OneDrive-UniversityofToronto/DATA1.xlsx")

# Import the second dataset
dataset2 <- read_excel("/Users/luiscalderon/Library/CloudStorage/OneDrive-UniversityofToronto/DATA2.xlsx")

# Inspect the first few rows of each dataset
head(dataset1nfl)
head(dataset2kansaschief)

# Step 1: Prepare your dataset
data <- data.frame(
  Year = c(2001:2011),
  Annual_revenue = c(4280, 4940, 5330, 6030, 6160, 6540, 7090, 7570, 8020, 8350, 8820),
  Total_Annual_Attendance = c(16358848, 16968313, 17005508, 17270486, 17200324, 17606057, 17506509, 16190099, 17146404, 17007172, 17124389),
  Fan_Cost_Index = c(303.0091, 290.4119, 301.6822, 312.7131, 329.8203, 346.1584, 367.3122, 396.3550, 412.6287, 420.5128, 427.3219),
  NFL_TV_Contracts = c(17600, 17600, 17600, 17600, 17600, 23910, 23910, 23910, 23910, 23910, 20410)
)

# Step 2: Load necessary packages (none needed for this example since we're using base R functions)

# Step 3: Create the model
model <- lm(Annual_revenue ~ Total_Annual_Attendance + Fan_Cost_Index + NFL_TV_Contracts, data = data)

# Step 4: Analyze the model
summary(model)

library(ggplot2)

# Plotting with ggplot2
ggplot(data, aes(x=Total_Annual_Attendance, y=Annual_revenue)) +
  geom_point() +
  geom_smooth(method=lm, color="blue") +
  labs(title="Annual Revenue vs. Total Annual Attendance", x="Total Annual Attendance", y="Annual Revenue (in million U.S. dollars)")

ggplot(data, aes(x=Fan_Cost_Index, y=Annual_revenue)) +
  geom_point() +
  geom_smooth(method=lm, color="red") +
  labs(title="Annual Revenue vs. Fan Cost Index", x="Fan Cost Index", y="Annual Revenue (in million U.S. dollars)")

ggplot(data, aes(x=NFL_TV_Contracts, y=Annual_revenue)) +
  geom_point() +
  geom_smooth(method=lm, color="green") +
  labs(title="Annual Revenue vs. NFL TV Contracts", x="NFL TV Contracts (millions, annually)", y="Annual Revenue (in million U.S. dollars)")



