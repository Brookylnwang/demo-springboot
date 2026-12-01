pipeline {
    agent any
    environment {
        APP_NAME = "demo-springboot"
    }
    stages {
        stage('拉取代码') {
            steps {
                checkout scm
            }
        }
        stage('单元测试') {
            steps {
                sh 'mvn -B test'
            }
            post {
                always {
                    junit 'target/surefire-reports/*.xml'
                }
            }
        }
        stage('Maven打包') {
            steps {
                sh 'mvn clean package -DskipTests'
            }
            post {
                always {
                    archiveArtifacts artifacts: 'target/*.jar', fingerprint: true
                }
            }
        }
        stage('部署测试环境') {
            when {
                branch 'develop'
            }
            steps {
                sh './deploy.sh test'
            }
        }
        stage('生产审批') {
            when {
                branch 'main'
            }
            steps {
                timeout(time: 10, unit: 'MINUTES') {
                    input message: '确认部署生产？', ok: '确认上线'
                }
            }
        }
        stage('部署生产环境') {
            when {
                branch 'main'
            }
            steps {
                sh './deploy.sh prod'
            }
        }
    }
    post {
        success {
            echo "✅ 流水线构建成功"
        }
        failure {
            echo "❌ 流水线失败，请查看日志"
        }
        always {
            cleanWs()
        }
    }
}

