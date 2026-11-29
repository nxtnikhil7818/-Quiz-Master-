-- QuizMaster database setup. Run once:  mysql -u root -p < database.sql
CREATE DATABASE IF NOT EXISTS quizmaster;
USE quizmaster;

CREATE TABLE IF NOT EXISTS questions (
    id            INT AUTO_INCREMENT PRIMARY KEY,
    category      VARCHAR(50)  NOT NULL,
    question_text VARCHAR(500) NOT NULL,
    option1       VARCHAR(200) NOT NULL,
    option2       VARCHAR(200) NOT NULL,
    option3       VARCHAR(200) NOT NULL,
    option4       VARCHAR(200) NOT NULL,
    correct_option TINYINT     NOT NULL CHECK (correct_option BETWEEN 1 AND 4)
);

CREATE TABLE IF NOT EXISTS results (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    player_name VARCHAR(50) NOT NULL,
    score       INT NOT NULL,
    total       INT NOT NULL,
    category    VARCHAR(50) NOT NULL,
    played_at   TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Sample questions
INSERT INTO questions (category, question_text, option1, option2, option3, option4, correct_option) VALUES
('Java','Which keyword is used to inherit a class in Java?','implements','extends','inherits','super',2),
('Java','Which method is the entry point of a Java program?','start()','run()','main()','init()',3),
('Java','Which of these is NOT a primitive data type in Java?','int','boolean','String','char',3),
('Java','What is the size of an int in Java?','8 bits','16 bits','32 bits','64 bits',3),
('Java','Which collection does not allow duplicate elements?','List','Set','ArrayList','LinkedList',2),
('Java','Which keyword prevents a method from being overridden?','static','final','private','abstract',2),
('Java','Which package contains the Swing classes?','java.awt','javax.swing','java.gui','javax.servlet',2),
('Java','Which interface must a class implement to run in a thread?','Runnable','Callable','Serializable','Cloneable',1),
('Java','What does JVM stand for?','Java Variable Machine','Java Virtual Machine','Joint Virtual Method','Java Verified Module',2),
('Java','Which exception is thrown when dividing an integer by zero?','IOException','NullPointerException','ArithmeticException','NumberFormatException',3),
('Servlet','Which method of a servlet handles HTTP GET requests?','doGet()','getRequest()','service()','handleGet()',1),
('Servlet','Which file configures servlets in a classic web application?','pom.xml','web.xml','build.xml','server.xml',2),
('Servlet','Which class represents the HTTP request in a servlet?','HttpResponse','ServletContext','HttpServletRequest','RequestDispatcher',3),
('Servlet','Which server is commonly used to run servlets?','Apache Tomcat','Nginx','Redis','Node.js',1),
('Servlet','A web application is packaged as which file type?','JAR','WAR','ZIP','EXE',2),
('JDBC','Which interface is used to run a precompiled SQL statement?','Statement','PreparedStatement','ResultSet','DriverManager',2),
('JDBC','Which class is used to get a database Connection?','DriverManager','Connection','Driver','SQLClient',1),
('JDBC','Which method moves a ResultSet to the next row?','next()','move()','forward()','advance()',1),
('General','Which planet is known as the Red Planet?','Venus','Mars','Jupiter','Saturn',2),
('General','What is the capital of India?','Mumbai','Kolkata','New Delhi','Chennai',3),
('General','Which gas do plants absorb from the air?','Oxygen','Nitrogen','Carbon dioxide','Hydrogen',3),
('Computer','What does CPU stand for?','Central Processing Unit','Central Program Utility','Computer Personal Unit','Control Process Unit',1),
('Computer','Which language is used to style web pages?','HTML','CSS','SQL','Java',2),
('Computer','What does SQL stand for?','Structured Query Language','Simple Question List','Standard Query Logic','Stored Query Language',1);
