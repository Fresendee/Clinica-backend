pipeline {
  agent any
  tools { maven 'Maven 3.8.6' }
  stages {
    stage('Checkout') {
      steps { checkout scm }
    }
    stage('Build') {
      steps { sh 'mvn -B -DskipTests package' }
    }
    stage('Test') {
      steps { sh 'mvn test' }
    }
    stage('Sonar') {
      steps {
        withSonarQubeEnv('sonarqube') {
          sh 'mvn sonar:sonar'
        }
      }
    }
    stage('Publish') {
      steps {
        sh 'mvn deploy -DskipTests'
      }
    }
    stage('Docker Build') {
      steps {
        sh 'docker build -t myrepo/clinica-backend:latest .'
      }
    }
  }
}
