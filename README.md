# QuizMaster

A Java Swing desktop quiz application. Questions, categories and results are stored in a **MySQL** database and accessed through **JDBC**. Built with **Maven**.

## Features
- Choose your name, category and number of questions
- 20-second timer per question (auto-skips when time runs out)
- Random question order every game
- Result screen with a review of every answer
- Leaderboard (top 5) stored in the database
- "Add Question" screen to add new questions to the database from the GUI

## Requirements
- Java JDK 17 or newer
- Maven 3.6+
- MySQL Server 8+ (running on localhost:3306)

## Setup
1. **Create the database and tables** (also inserts sample questions):
   ```
   mysql -u root -p < database.sql
   ```
2. **Set your MySQL username and password** in `src/main/resources/db.properties`:
   ```
   db.url=jdbc:mysql://localhost:3306/quizmaster
   db.user=root
   db.password=YOUR_PASSWORD
   ```
   (Tip: a `db.properties` file placed next to the JAR overrides the bundled one, so no rebuild is needed.)
3. **Build the JAR:**
   ```
   mvn clean package
   ```
4. **Run:**
   ```
   java -jar target/QuizMaster-1.0.jar
   ```

If the app shows "Could not connect to the MySQL database", check that MySQL is running, `database.sql` was executed and the password in `db.properties` is correct.

## Project structure
```
QuizMaster/
  pom.xml                       Maven build (MySQL driver + shade plugin for a runnable JAR)
  database.sql                  database schema and sample data
  src/main/resources/db.properties
  src/main/java/com/quizmaster/
    Main.java                   entry point, checks DB connection
    model/                      Question, ScoreRecord (plain data classes)
    db/                         DBConnection, DAO interfaces and JDBC implementations
    service/QuizEngine.java     quiz logic (score, order, answers) - no GUI or DB code
    ui/                         QuizFrame (3 screens) and AddQuestionDialog
  src/test/java/com/quizmaster/QuizEngineTest.java
```

## Design
- **Layered:** `ui` -> `service` / `db` -> `model`. The GUI never writes SQL.
- **DAO pattern:** `QuestionDao` and `ScoreDao` are interfaces, `JdbcQuestionDao` and `JdbcScoreDao` implement them with `PreparedStatement` (safe from SQL injection). Tests use in-memory versions.
- **Error handling:** SQL errors are wrapped in `DataAccessException` and shown in friendly dialogs.

## Run the tests
```
mvn compile
javac -d target/test-classes -cp target/classes src/test/java/com/quizmaster/QuizEngineTest.java
java -cp target/classes:target/test-classes com.quizmaster.QuizEngineTest
```
(On Windows use `;` instead of `:` in the classpath.)

## Database tables
- `questions(id, category, question_text, option1..option4, correct_option)`
- `results(id, player_name, score, total, category, played_at)`
