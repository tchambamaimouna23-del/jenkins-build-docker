

node {
    def app
    def imageTag = "version-${env.BUILD_NUMBER}"

    stage('Clone') {
        checkout scm
    }

    stage('Build image') {
        app = docker.build(
            "registry.gitlab.com/tchambamaimouna23/presentations-jenkins:${imageTag}"
        )
    }

    stage('Run image') {
        app.withRun('-p 8085:8080') { c ->
            sh 'docker ps'
            sh 'sleep 20'
            sh 'curl http://192.168.231.130:8085'
        }
    }

    stage('Push image') {
        docker.withRegistry('https://registry.gitlab.com', 'reg1') {
            app.push()
            app.push('latest')
        }
    }
}
