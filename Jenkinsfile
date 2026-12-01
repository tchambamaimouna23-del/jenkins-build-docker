
node {
    def app

    stage('Clone') {
        checkout scm
    }

    stage('Build image') {
        app = docker.build("registry.gitlab.com/tchambamaimouna23/presentations-jenkins:latest")
    }

    stage('Run image') {
        app.withRun('-p 8085:80') { c ->

            sh 'docker ps'

            sh 'curl http://192.168.231.130:8085'
        }
    }

    stage('Push image') {
        docker.withRegistry('https://registry.gitlab.com', 'reg1') {
            app.push()
        }
    }
}

