pipeline {
    agent any
    environment {
        APP01 = 'itmadmin@192.168.139.20'
        SSH_OPTS = '-i C:\\ProgramData\\Jenkins\\.ssh\\id_itm -o StrictHostKeyChecking=accept-new -o UserKnownHostsFile=C:\\ProgramData\\Jenkins\\.ssh\\known_hosts'
    }
    stages {
        stage('Build frontend') {
            steps {
                dir('frontend') {
                    bat 'dotnet build --configuration Release'
                }
            }
        }
        stage('Security test') {
            steps {
                dir('frontend') {
                    powershell '''
                        $out = dotnet list package --vulnerable --include-transitive | Out-String
                        Write-Output $out
                        if ($out -match "has the following vulnerable packages") {
                            Write-Error "Kwetsbare pakketten gevonden"
                            exit 1
                        }
                        Write-Output "Security test geslaagd: geen kwetsbare pakketten"
                    '''
                }
            }
        }
        stage('Deploy test') {
            steps {
                bat 'ssh %SSH_OPTS% %APP01% "cd ~/EasyDevOps && git fetch -q origin && git checkout -q -f %GIT_COMMIT% && bash scripts/deploy-easydevops.sh test %BUILD_NUMBER%"'
                powershell '''
                    Start-Sleep -Seconds 5
                    $r = Invoke-WebRequest -Uri "http://192.168.139.20:5051" -UseBasicParsing
                    if ($r.Content -notmatch "EasyDevOps") { Write-Error "Test werkt niet"; exit 1 }
                    Write-Output "Smoke test geslaagd op test"
                '''
            }
        }
        stage('Goedkeuring CAB') {
            when { not { changelog '.*\\[standaard\\].*' } }
            steps {
                input message: 'Release naar productie vrijgeven?', ok: 'Vrijgeven'
            }
        }
        stage('Deploy productie') {
            steps {
                bat 'ssh %SSH_OPTS% %APP01% "cd ~/EasyDevOps && bash scripts/deploy-easydevops.sh productie %BUILD_NUMBER%"'
            }
        }
    }
}
