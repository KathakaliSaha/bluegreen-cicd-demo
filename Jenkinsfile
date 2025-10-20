pipeline {
    agent any

    environment {
        DOCKER_USERNAME = "kathakali1607"        // <-- Change this
        DOCKER_IMAGE = "${DOCKER_USERNAME}/py-cicd-demo"
        GIT_REPO_URL = "https://github.com/KathakaliSaha/bluegreen-cicd-demo.git"             // <-- Change this
        KUBE_NAMESPACE = "default"
    }

    stages {

        stage('Checkout') {
            steps {
                git url: "${GIT_REPO_URL}", branch: 'main'
            }
        }

        stage('Build Docker Image') {
            steps {
                script {
                    echo "🔧 Building Docker image: ${DOCKER_IMAGE}:${env.BUILD_NUMBER}"
                    sh """
                        docker build -t ${DOCKER_IMAGE}:${env.BUILD_NUMBER} -f Dockerfile .
                        docker push ${DOCKER_IMAGE}:${env.BUILD_NUMBER}
                    """
                    echo "✅ Docker image built and pushed successfully"
                }
            }
        }

        stage('Blue-Green Deployment') {
            steps {
                script {
                    echo "🔍 Checking current active deployment color..."
                    def currentColor = sh(
                        script: "kubectl get svc py-app -o jsonpath='{.spec.selector.version}' 2>/dev/null || echo 'none'",
                        returnStdout: true
                    ).trim()

                    def newColor = (currentColor == "blue") ? "green" : "blue"
                    echo "🟢 Current color: ${currentColor}"
                    echo "🆕 Deploying new color: ${newColor}"

                    // Apply deployment YAML
                    sh "sed 's/{{TAG}}/${env.BUILD_NUMBER}/g' kubernetes/deployment-${newColor}.yaml | kubectl apply -f -"

                    // Apply service YAML
                    sh "kubectl apply -f kubernetes/service.yaml"

                    echo "✅ Blue-Green deployment completed. Current live version: ${newColor}"
                }
            }
        }

    }

    post {
        success {
            echo "🎉 Pipeline completed successfully!"
        }
        failure {
            echo "❌ Pipeline failed!"
        }
    }
}