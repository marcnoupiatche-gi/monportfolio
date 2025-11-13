pipeline {
    agent any  // Utilise n'importe quel agent Jenkins

    environment {
        SLACK_CHANNEL = '#mon-pipeline'  // CHANGE ICI : ton canal Slack personnalisé
        REPO_URL = 'https://github.com/marcnoupiatche-gi/monportfolio.git'  // CHANGE : ton repo GitHub
    }

    triggers {
        pollSCM('H/5 * * * *')  // Vérifie toutes les 5 min (ou webhook pour instantané)
    }

    stages {
        stage('Clonage') {
            steps {
                slackSend channel: SLACK_CHANNEL, color: 'good', message: "*Pipeline Démarré !*\nStage : Clonage\nBranche : dev\nBuild #${env.BUILD_NUMBER}"

                checkout([
                    $class: 'GitSCM',
                    branches: [[name: 'dev']],
                    userRemoteConfigs: [[
                        url: "${REPO_URL}",
                        credentialsId: 'git-token-cred'  // Ton credential Git
                    ]]
                ])

                slackSend channel: SLACK_CHANNEL, color: 'good', message: "✅ Clonage réussi ! Commit: ${sh(returnStdout: true, script: 'git rev-parse HEAD').trim().take(7)}"
            }
            post {
                failure {
                    slackSend channel: SLACK_CHANNEL, color: 'danger', message: "❌ ÉCHEC Clonage !"
                }
            }
        }

        stage('Build') {
            steps {
                slackSend channel: SLACK_CHANNEL, color: 'warning', message: "🔨 Début Build..."

                // EXEMPLE GÉNÉRIQUE - ADAPTE À TON PROJET
                stage('Build') {
    steps {
        sh 'echo "Pas de build nécessaire"'
    }
}

stage('Deploy') {
    steps {
        sh 'rsync -avz . user@serveur:/var/www/mon-site/'
    }
}

                slackSend channel: SLACK_CHANNEL, color: 'good', message: "✅ Build terminé avec succès !"
            }
            post {
                failure {
                    slackSend channel: SLACK_CHANNEL, color: 'danger', message: "❌ ÉCHEC Build !"
                }
            }
        }

        stage('Deploy') {
            steps {
                slackSend channel: SLACK_CHANNEL, color: 'warning', message: "🚀 Début Deploy..."

                // EXEMPLE GÉNÉRIQUE - ADAPTE
                stage('Build') {
    steps {
        sh 'echo "Pas de build nécessaire"'
    }
}

stage('Deploy') {
    steps {
        sh 'rsync -avz . user@serveur:/var/www/mon-site/'
    }
}

                slackSend channel: SLACK_CHANNEL, color: 'good', message: "✅ Deploy terminé avec succès !"
            }
            post {
                failure {
                    slackSend channel: SLACK_CHANNEL, color: 'danger', message: "❌ ÉCHEC Deploy !"
                }
            }
        }
    }

    post {
        success {
            slackSend channel: SLACK_CHANNEL, color: 'good', message: "🎉 *Pipeline TERMINÉ AVEC SUCCÈS !*"
        }
        failure {
            slackSend channel: SLACK_CHANNEL, color: 'danger', message: "💥 *Pipeline ÉCHEC Pipeline ! Vérifie les logs."
        }
        always {
            cleanWs()  // Nettoie le workspace
        }
    }
}
