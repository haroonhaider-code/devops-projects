pipeline {
    agent any

    environment {
        IMAGE = '<registry>/<image-name>'
        TAG = "${env.BUILD_NUMBER}"
    }

    stages {
        stage('Unit Tests') {
            steps { sh 'mvn -q test' }
        }
        stage('Integration Tests') {
            steps {
                sh '''
                    docker compose -f docker-compose.test.yml up -d db
                    mvn -q verify -DskipUnitTests
                    docker compose -f docker-compose.test.yml down -v
                '''
            }
        }
        stage('Build Image') {
            steps { sh "docker build -t ${IMAGE}:${TAG} ." }
        }
        stage('Deploy Staging') {
            steps {
                sh "docker compose -f docker-compose.staging.yml up -d"
            }
        }
        stage('Smoke Tests') {
            steps {
                sh '''
                    for i in $(seq 1 15); do
                      curl -fs http://<staging-host>/health && exit 0
                      sleep 4
                    done
                    echo "Staging never became healthy" && exit 1
                '''
            }
        }
        stage('Approve Production') {
            steps {
                input message: 'Smoke tests passed. Deploy to production?',
                      ok: 'Deploy'
            }
        }
        stage('Deploy Production') {
            steps {
                script {
                    try {
                        sh "./deploy.sh ${IMAGE}:${TAG}"
                        sh 'curl -fs http://<prod-host>/health'
                    } catch (err) {
                        echo 'Production health check failed - rolling back'
                        sh './deploy.sh --rollback'
                        throw err
                    }
                }
            }
        }
    }
}
