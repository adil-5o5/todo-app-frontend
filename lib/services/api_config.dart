// API Configuration for Todo App
class ApiConfig {
  // Production server URL (your Render deployment)
  static const String baseUrl = 'https://todo-app-backend-znw7.onrender.com';

  // API Endpoints
  static String get loginEndpoint => '$baseUrl/login';
  static String get registrationEndpoint => '$baseUrl/registration';
  static String get todosEndpoint => '$baseUrl/todos';
  static String get addTodoEndpoint => '$baseUrl/todo';
  static String get deleteTodoEndpoint => '$baseUrl/deletetodo';
}

