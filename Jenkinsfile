pipeline {
    agent any
    stages {
        stage('Checkout') {
            steps {
                echo 'GitHub ton Code Aa Gaya! 🙏'
            }
        }
        stage('Build') {
            steps {
                sh 'docker build -t tau-ki-dukan .'
            }
        }
        stage('Deploy') {
            steps {
                sh 'docker stop tau-ki-dukan || true'
                sh 'docker rm tau-ki-dukan || true'
                sh 'docker run -d -p 8080:80 --name tau-ki-dukan tau-ki-dukan'
            }
        }
        stage('Ngrok - Public') {
            steps {
                sh 'pkill -f ngrok || true'
                sh 'nohup ngrok http 8080 > /tmp/ngrok.log 2>&1 &'
                sh 'sleep 8'
                sh 'curl -s http://127.0.0.1:4040/api/tunnels | grep -o "https://[^\\"]*ngrok-free.dev" | head -n 1'
            }
        }
    }
}
