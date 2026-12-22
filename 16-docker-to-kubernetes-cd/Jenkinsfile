pipeline {
    agent any

    environment {
        IMAGE = '<registry>/<image-name>'
        NAMESPACE = '<namespace>'
        DEPLOYMENT = '<deployment-name>'
    }

    stages {
        stage('Build & Test') {
            steps {
                checkout scm
                sh 'mvn -q clean verify'
            }
        }
        stage('Build & Push Image') {
            steps {
                script {
                    env.TAG = sh(script: 'git rev-parse --short HEAD',
                                 returnStdout: true).trim()
                }
                sh "docker build -t ${IMAGE}:${TAG} ."
                sh "docker push ${IMAGE}:${TAG}"
            }
        }
        stage('Deploy to Kubernetes') {
            steps {
                // Kubeconfig comes from a Jenkins credential file.
                withCredentials([file(credentialsId: 'kubeconfig',
                                      variable: 'KUBECONFIG')]) {
                    sh '''
                        kubectl -n "$NAMESPACE" set image \
                          deployment/"$DEPLOYMENT" \
                          app="$IMAGE:$TAG"
                        kubectl -n "$NAMESPACE" rollout status \
                          deployment/"$DEPLOYMENT" --timeout=180s
                    '''
                }
            }
        }
    }

    post {
        failure {
            echo 'Rollout failed. Roll back with: kubectl rollout undo deployment/<deployment-name>'
        }
    }
}
