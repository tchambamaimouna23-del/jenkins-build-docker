node {
    def app

    stage('Clone') {
        checkout scm
    }

    stage('Build image') {
        app = docker.build("mouna/nginx")
    }

    stage('Run image') {
        docker.image('mouna/nginx').withRun('-p 8085:80') { c ->

            sh 'docker ps'

            sh 'curl http://localhost:8085'
        }
    }
}
