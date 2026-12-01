node {
    def app

    stage('Clone') {
        checkout scm
    }

    stage('Build image') {
        app = docker.build("mouna/nginx")
    }

    stage('Run image') {
        docker.image('mouna/nginx').withRun('-p 8086:80') { c ->

            sh 'docker ps'

            sh 'curl http://192.168.231.130:8085'
        }
    }
}
