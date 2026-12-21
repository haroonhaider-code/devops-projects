// Declarative Jenkins pipeline: checkout -> build -> test -> docker -> deploy
// Replace every placeholder marked TODO with your own values.
pipeline {
    agent any

    environment {
        // TODO: your registry image name, e.g. "youruser/your-app"
        IMAGE_NAME = "youruser/your-app"
        IMAGE_TAG  = "${env.BUILD_NUMBER}"
    }

    stages {
        stage('Checkout') {
            steps {
                checkout scm
            }
        }

        stage('Build') {
            steps {
                // TODO: replace with your build command (npm ci, mvn package, ...)
                sh 'echo "Building application..."'
            }
        }

        stage('Test') {
            steps {
                // TODO: replace with your test command (npm test, pytest, ...)
                sh 'echo "Running tests..."'
            }
        }

        stage('Docker Build') {
            steps {
                sh "docker build -t ${IMAGE_NAME}:${IMAGE_TAG} -t ${IMAGE_NAME}:latest ."
            }
        }

        stage('Docker Push') {
            steps {
                // TODO: create this credential in Jenkins (username + password/token)
                withCredentials([usernamePassword(
                        credentialsId: 'docker-registry-creds',
                        usernameVariable: 'REG_USER',
                        passwordVariable: 'REG_PASS')]) {
                    sh 'echo "$REG_PASS" | docker login -u "$REG_USER" --password-stdin'
                    sh "docker push ${IMAGE_NAME}:${IMAGE_TAG}"
                    sh "docker push ${IMAGE_NAME}:latest"
                }
            }
        }

        stage('Deploy') {
            steps {
                // TODO: replace with your deploy step, for example:
                // sh "kubectl set image deployment/your-app app=${IMAGE_NAME}:${IMAGE_TAG}"
                sh 'echo "Deploying ${IMAGE_NAME}:${IMAGE_TAG} ..."'
            }
        }
    }

    post {
        always {
            sh 'docker logout || true'
            cleanWs()
        }
        success {
            echo "Pipeline succeeded: ${IMAGE_NAME}:${IMAGE_TAG}"
        }
        failure {
            echo 'Pipeline failed. Check the stage logs above.'
        }
    }
}
