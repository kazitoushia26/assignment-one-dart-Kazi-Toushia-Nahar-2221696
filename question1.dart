// Question 1: Basic Data Types & Functions
String name = "Kazi Toushia Nahar";
int age = 22;
double height = 1.65;
bool isStudent = true;

double calculateBMI(double weight, double heightParam) {
  return weight / (heightParam * heightParam);
}

String getGrade(int score) {
  if (score >= 90 && score <= 100) {
    return "A";
  } else if (score >= 80 && score < 90) {
    return "B";
  } else if (score >= 70 && score < 80) {
    return "C";
  } else if (score >= 60 && score < 70) {
    return "D";
  } else if (score >= 0 && score < 60) {
    return "F";
  } else {
    return "Invalid";
  }
}

void main() {
  double bmi = calculateBMI(150.0, 1.8);
  String grade = getGrade(85);

  print("Name: $name");
  print("Age: $age");
  print("Height: $height");
  print("Is Student: $isStudent");
  print("BMI: $bmi");
  print("Grade: $grade");
}
