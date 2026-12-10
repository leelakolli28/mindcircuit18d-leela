pipeline {
    agent any

    stages {
        stage('git checkout') {
            steps {
                echo 'cloning the git project repo'
		git branch: 'main', url: 'https://github.com/leelakolli28/mindcircuit18d-leela.git'
            }
        }

	stage('build Artifact') {
            steps {
                echo 'Building the artifact using maven'
		sh 'mvn clean install'
            }
        }


	stage('deploy') {
            steps {
                echo 'deploying to tomcat'
		deploy adapters: [tomcat9(alternativeDeploymentContext: '', credentialsId: 'tomcat', 
path: '', url: 'http://16.178.238.33:8090/')], contextPath: 'b18app', onFailure: false, war: '**/*.war'
            }
        }

    }
}




