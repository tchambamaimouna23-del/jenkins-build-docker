


node {
    def app
    def imageTag = "version-${env.BUILD_NUMBER}"
    def registryProjet = 'registry.gitlab.com/tchambamaimouna23/presentations-jenkins/wartest'

    stage('Clone') {
        checkout scm
    }

    stage('Build image') {
        app = docker.build("${registryProjet}:${imageTag}")
    }

    stage('Run image') {
        app.withRun("--name run-${env.BUILD_NUMBER} -p 8085:8080") { c ->
            sh 'docker ps'
            sh 'sleep 30'
            sh 'curl http://127.0.0.1:8085'
        }
    }

    stage('Push image') {
        docker.withRegistry('https://registry.gitlab.com', 'reg1') {
            app.push()
            app.push('latest')
        }
    }
}
