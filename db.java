import java.io.*;
import java.util.*;

// ===================== Student =====================
class Student {
    String id, name, dob, major, email, phone;

    public Student(String id, String name, String dob, String major, String email, String phone) {
        this.id = id;
        this.name = name;
        this.dob = dob;
        this.major = major;
        this.email = email;
        this.phone = phone;
    }

    public String toCSV() {
        return id + "," + name + "," + dob + "," + major + "," + email + "," + phone;
    }

    public static Student fromCSV(String line) {
        String[] parts = line.split(",");
        return new Student(parts[0], parts[1], parts[2], parts[3], parts[4], parts[5]);
    }

    @Override
    public String toString() {
        return id + " | " + name + " | " + dob + " | " + major + " | " + email + " | " + phone;
    }
}

// ===================== Course =====================
class Course {
    String id, code, name, credit, major;

    public Course(String id, String code, String name, String credit, String major) {
        this.id = id;
        this.code = code;
        this.name = name;
        this.credit = credit;
        this.major = major;
    }

    public String toCSV() {
        return id + "," + code + "," + name + "," + credit + "," + major;
    }

    public static Course fromCSV(String line) {
        String[] parts = line.split(",");
        return new Course(parts[0], parts[1], parts[2], parts[3], parts[4]);
    }

    @Override
    public String toString() {
        return id + " | " + code + " | " + name + " | " + credit + " | " + major;
    }
}

// ===================== Enrollment =====================
class Enrollment {
    String studentId, courseId, grade, semester;

    public Enrollment(String studentId, String courseId, String grade, String semester) {
        this.studentId = studentId;
        this.courseId = courseId;
        this.grade = grade;
        this.semester = semester;
    }

    public String toCSV() {
        return studentId + "," + courseId + "," + grade + "," + semester;
    }

    public static Enrollment fromCSV(String line) {
        String[] parts = line.split(",");
        return new Enrollment(parts[0], parts[1], parts[2], parts[3]);
    }

    @Override
    public String toString() {
        return "StudentID=" + studentId + " | CourseID=" + courseId + " | Grade=" + grade + " | Semester=" + semester;
    }
}

// ===================== DataManager =====================
class DataManager {
    private static final String STUDENT_FILE = "students.csv";
    private static final String COURSE_FILE = "courses.csv";
    private static final String ENROLLMENT_FILE = "enrollments.csv";

    // ---- SAVE (Append New) ----
    public static void saveStudent(Student s) throws IOException {
        try (FileWriter fw = new FileWriter(STUDENT_FILE, true)) {
            fw.write(s.toCSV() + "\n");
        }
    }

    public static void saveCourse(Course c) throws IOException {
        try (FileWriter fw = new FileWriter(COURSE_FILE, true)) {
            fw.write(c.toCSV() + "\n");
        }
    }

    public static void saveEnrollment(Enrollment e) throws IOException {
        try (FileWriter fw = new FileWriter(ENROLLMENT_FILE, true)) {
            fw.write(e.toCSV() + "\n");
        }
    }

    // ---- LOAD ----
    public static List<Student> loadStudents() throws IOException {
        List<Student> list = new ArrayList<>();
        File f = new File(STUDENT_FILE);
        if (!f.exists()) return list;
        try (BufferedReader br = new BufferedReader(new FileReader(f))) {
            String line;
            while ((line = br.readLine()) != null) {
                list.add(Student.fromCSV(line));
            }
        }
        return list;
    }

    public static List<Course> loadCourses() throws IOException {
        List<Course> list = new ArrayList<>();
        File f = new File(COURSE_FILE);
        if (!f.exists()) return list;
        try (BufferedReader br = new BufferedReader(new FileReader(f))) {
            String line;
            while ((line = br.readLine()) != null) {
                list.add(Course.fromCSV(line));
            }
        }
        return list;
    }

    public static List<Enrollment> loadEnrollments() throws IOException {
        List<Enrollment> list = new ArrayList<>();
        File f = new File(ENROLLMENT_FILE);
        if (!f.exists()) return list;
        try (BufferedReader br = new BufferedReader(new FileReader(f))) {
            String line;
            while ((line = br.readLine()) != null) {
                list.add(Enrollment.fromCSV(line));
            }
        }
        return list;
    }

    // ---- WRITE HELPERS ----
    private static void writeStudents(List<Student> students) throws IOException {
        try (FileWriter fw = new FileWriter(STUDENT_FILE, false)) {
            for (Student s : students) fw.write(s.toCSV() + "\n");
        }
    }

    private static void writeCourses(List<Course> courses) throws IOException {
        try (FileWriter fw = new FileWriter(COURSE_FILE, false)) {
            for (Course c : courses) fw.write(c.toCSV() + "\n");
        }
    }

    private static void writeEnrollments(List<Enrollment> enrollments) throws IOException {
        try (FileWriter fw = new FileWriter(ENROLLMENT_FILE, false)) {
            for (Enrollment e : enrollments) fw.write(e.toCSV() + "\n");
        }
    }

    // ---- UPDATE ----
    public static void updateStudent(Student updated) throws IOException {
        List<Student> students = loadStudents();
        for (int i = 0; i < students.size(); i++) {
            if (students.get(i).id.equals(updated.id)) {
                students.set(i, updated);
                writeStudents(students);
                return;
            }
        }
    }

    public static void updateCourse(Course updated) throws IOException {
        List<Course> courses = loadCourses();
        for (int i = 0; i < courses.size(); i++) {
            if (courses.get(i).id.equals(updated.id)) {
                courses.set(i, updated);
                writeCourses(courses);
                return;
            }
        }
    }

    public static void updateEnrollment(Enrollment updated) throws IOException {
        List<Enrollment> enrollments = loadEnrollments();
        for (int i = 0; i < enrollments.size(); i++) {
            if (enrollments.get(i).studentId.equals(updated.studentId) && enrollments.get(i).courseId.equals(updated.courseId)) {
                enrollments.set(i, updated);
                writeEnrollments(enrollments);
                return;
            }
        }
    }

    // ---- DELETE ----
    public static void deleteStudent(String id) throws IOException {
        List<Student> students = loadStudents();
        students.removeIf(s -> s.id.equals(id));
        writeStudents(students);
    }

    public static void deleteCourse(String id) throws IOException {
        List<Course> courses = loadCourses();
        courses.removeIf(c -> c.id.equals(id));
        writeCourses(courses);
    }

    public static void deleteEnrollment(String studentId, String courseId) throws IOException {
        List<Enrollment> enrollments = loadEnrollments();
        enrollments.removeIf(e -> e.studentId.equals(studentId) && e.courseId.equals(courseId));
        writeEnrollments(enrollments);
    }

    // ---- UPSERT ----
    public static void upsertStudent(Student s) throws IOException {
        List<Student> students = loadStudents();
        boolean found = false;
        for (int i = 0; i < students.size(); i++) {
            if (students.get(i).id.equals(s.id)) {
                students.set(i, s);
                found = true;
                break;
            }
        }
        if (found) writeStudents(students); else saveStudent(s);
    }

    public static void upsertCourse(Course c) throws IOException {
        List<Course> courses = loadCourses();
        boolean found = false;
        for (int i = 0; i < courses.size(); i++) {
            if (courses.get(i).id.equals(c.id)) {
                courses.set(i, c);
                found = true;
                break;
            }
        }
        if (found) writeCourses(courses); else saveCourse(c);
    }

    public static void upsertEnrollment(Enrollment e) throws IOException {
        List<Enrollment> enrollments = loadEnrollments();
        boolean found = false;
        for (int i = 0; i < enrollments.size(); i++) {
            if (enrollments.get(i).studentId.equals(e.studentId) && enrollments.get(i).courseId.equals(e.courseId)) {
                enrollments.set(i, e);
                found = true;
                break;
            }
        }
        if (found) writeEnrollments(enrollments); else saveEnrollment(e);
    }
}

// ===================== MainApp =====================
public class MainApp {
    public static void main(String[] args) throws Exception {
        Scanner sc = new Scanner(System.in);
        while (true) {
            System.out.println("\\n===== MENU =====");
            System.out.println("1. Add Student");
            System.out.println("2. Add Course");
            System.out.println("3. Add Enrollment");
            System.out.println("4. View Student Details");
            System.out.println("5. View Course Details");
            System.out.println("6. Update Student");
            System.out.println("7. Delete Student");
            System.out.println("8. Exit");
            System.out.print("Choose: ");
            int ch = Integer.parseInt(sc.nextLine());

            if (ch == 1) {
                System.out.print("ID: "); String id = sc.nextLine();
                System.out.print("Name: "); String name = sc.nextLine();
                System.out.print("DOB: "); String dob = sc.nextLine();
                System.out.print("Major: "); String major = sc.nextLine();
                System.out.print("Email: "); String email = sc.nextLine();
                System.out.print("Phone: "); String phone = sc.nextLine();
                DataManager.upsertStudent(new Student(id, name, dob, major, email, phone));
                System.out.println("Student saved.");
            }
            else if (ch == 2) {
                System.out.print("ID: "); String id = sc.nextLine();
                System.out.print("Code: "); String code = sc.nextLine();
                System.out.print("Name: "); String name = sc.nextLine();
                System.out.print("Credit: "); String credit = sc.nextLine();
                System.out.print("Major: "); String major = sc.nextLine();
                DataManager.upsertCourse(new Course(id, code, name, credit, major));
                System.out.println("Course saved.");
            }
            else if (ch == 3) {
                System.out.print("Student ID: "); String sid = sc.nextLine();
                System.out.print("Course ID: "); String cid = sc.nextLine();
                System.out.print("Grade: "); String grade = sc.nextLine();
                System.out.print("Semester: "); String sem = sc.nextLine();
                DataManager.upsertEnrollment(new Enrollment(sid, cid, grade, sem));
                System.out.println("Enrollment saved.");
            }
            else if (ch == 4) {
                System.out.print("Enter Student ID: "); String id = sc.nextLine();
                List<Student> students = DataManager.loadStudents();
                List<Course> courses = DataManager.loadCourses();
                List<Enrollment> enrollments = DataManager.loadEnrollments();
                for (Student s : students) {
                    if (s.id.equals(id)) {
                        System.out.println("Student: " + s);
                        for (Enrollment e : enrollments) {
                            if (e.studentId.equals(id)) {
                                for (Course c : courses) {
                                    if (c.id.equals(e.courseId)) {
                                        System.out.println(" -> " + c.name + " (" + c.code + ") | Grade: " + e.grade + " | " + e.semester);
                                    }
                                }
                            }
                        }
                    }
                }
            }
            else if (ch == 5) {
                System.out.print("Enter Course ID: "); String id = sc.nextLine();
                List<Student> students = DataManager.loadStudents();
                List<Course> courses = DataManager.loadCourses();
                List<Enrollment> enrollments = DataManager.loadEnrollments();
                for (Course c : courses) {
                    if (c.id.equals(id)) {
                        System.out.println("Course: " + c);
                        for (Enrollment e : enrollments) {
                            if (e.courseId.equals(id)) {
                                for (Student s : students) {
                                    if (s.id.equals(e.studentId)) {
                                        System.out.println(" -> " + s.name + " | Grade: " + e.grade + " | " + e.semester);
                                    }
                                }
                            }
                        }
                    }
                }
            }
            else if (ch == 6) {
                System.out.print("Enter Student ID to update: "); String id = sc.nextLine();
                System.out.print("New Name: "); String name = sc.nextLine();
                System.out.print("New DOB: "); String dob = sc.nextLine();
                System.out.print("New Major: "); String major = sc.nextLine();
                System.out.print("New Email: "); String email = sc.nextLine();
                System.out.print("New Phone: "); String phone = sc.nextLine();
                DataManager.updateStudent(new Student(id, name, dob, major, email, phone));
                System.out.println("Student updated.");
            }
            else if (ch == 7) {
                System.out.print("Enter Student ID to delete: "); String id = sc.nextLine();
                DataManager.deleteStudent(id);
                System.out.println("Student deleted.");
            }
            else if (ch == 8) {
                break;
            }
        }
        sc.close();
    }
}
