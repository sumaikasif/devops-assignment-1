# DevOps Assignment 1

**Name:** Sumaika 
**Student ID:** 65651

## Part 1

### Task 1
**Two problems in this setup:**
1. **Communication Gap & Blame Game:** Developers finish work in 2 weeks but operations deploy in 3 months, leading to frustration and blaming each other when things break.
2. **Slow Releases / Big Bang Deployments:** Waiting 3 months to deploy means a huge amount of code is pushed at once. This makes it very hard to find bugs and increases the risk of failure.

**How DevOps fixes this:**
1. DevOps encourages **Collaboration and Shared Responsibility**. Developers and Operations work together as one team, which removes the blame game.
2. DevOps uses **CI/CD (Continuous Integration/Continuous Deployment)** to release small changes frequently (daily or weekly). This makes deployments safer and easier to fix if something breaks.

### Task 2
**Eight stages of the DevOps lifecycle and a free tool for each:**
1. **Plan** (Jira)
2. **Code** (Git / GitHub)
3. **Build** (Maven / Jenkins)
4. **Test** (Selenium / JUnit)
5. **Release** (Jenkins / GitLab CI)
6. **Deploy** (Docker / Kubernetes)
7. **Operate** (Ansible / Terraform)
8. **Monitor** (Prometheus / Grafana)

### Task 3
**Concrete actions for the five CALMS pillars:**
* **Culture:** Hold a 10-minute daily standup meeting where everyone shares what they are working on without fear of blame.
* **Automation:** Write Bash scripts or CI/CD pipelines to automate testing and deployment instead of doing it manually.
* **Lean:** Break big tasks into smaller chunks and remove any steps in the workflow that do not add value.
* **Measurement:** Use tools to track how many times deployments fail and how fast they are fixed (DORA metrics).
* **Sharing:** Document the code properly and share knowledge with teammates using tools like GitHub.

### Task 4
**(a) Four DORA metrics:**
* **Speed Metrics:**
  1. Deployment Frequency (How often you deploy)
  2. Lead Time for Changes (Time from code commit to deployment)
* **Stability Metrics:**
  3. Change Failure Rate (How many deployments fail)
  4. Time to Restore Service (How fast you recover from a failure)

**(b) Match practices to the Three Ways:**
* Automated test that fails a push within minutes -> **Feedback** (You get quick feedback on your mistakes).
* A blameless review after an outage -> **Continual Learning** (Learning from mistakes without blaming people).
* Releasing small changes every day -> **Flow** (Keeping work moving smoothly without bottlenecks).

## Part 3, Task 1

Commands:
```
mkdir -p ~/devops-assignment-1
cd ~/devops-assignment-1
git init
git config user.name "Sumaika"
git config user.email "sumaikasif@gmail.com"
```

Output:
Initialized empty Git repository in /home/sumaika/devops-assignment-1/.git/
Sumaika
sumaikasif@gmail.com

Explanation:
I created a new folder for the assignment and initialized a Git repository inside it.
Then, I set my name and email address so that my name will appear on all future commits I make.

## Part 3, Task 2

Commands:
```
touch README.md .gitignore
printf '*.log\ntmp/\n.env\n' > .gitignore
touch server.log
mkdir tmp
touch tmp/test.txt
touch .env
git status
git add .
git commit -m "Part 3 Task 2: Initial setup with README and gitignore"
```

Output:
On branch main

No commits yet

Untracked files:
  (use "git add <file>..." to include in what will be committed)
        .gitignore
        README.md
        answer.md
        answers.md

nothing added to commit but untracked files present (use "git add" to track)

Explanation:
I created the required files and added rules to the .gitignore file.
The .gitignore file successfully prevented server.log, the tmp folder, 
and the .env file from showing up in git status.Finally, I staged
and committed the remaining files.

## Part 3, Task 3

Commands:
```
echo "This is my DevOps Assignment repository." >> README.md
git status
git add README.md
git status
git commit -m "Part 3 Task 3: Update README with description"
```

Output:
On branch main
Changes not staged for commit:
  (use "git add <file>..." to update what will be committed)
  (use "git restore <file>..." to discard changes in working directory)
        modified:   README.md
        modified:   answers.md

no changes added to commit (use "git add" and/or "git commit -a")
On branch main
Changes to be committed:
  (use "git restore --staged <file>..." to unstage)
        modified:   README.md

Changes not staged for commit:
  (use "git add <file>..." to update what will be committed)
  (use "git restore <file>..." to discard changes in working directory)
        modified:   answers.md

main XXXXXXX Part 3 Task 3: Update README with description
1 file changed, 1 insertion(+)

Explanation:
After editing README.md, the changes were in the **Working Directory**.
When I ran `git add`, the changes moved to the **Staging Area**.Finally, 
after running `git commit`, the changes were saved permanently in the **Repository**.


# Part 3, Task 4

Commands:

```
git branch -M main
git remote add origin git@github.com:sumaikasif/devops-assignment-1.git
git push -u origin main
git remote -v
git log --oneline
git push
```

Output:
origin  git@github.com:sumaikasif/devops-assignment-1.git (fetch)
origin  git@github.com:sumaikasif/devops-assignment-1.git (push)
87dfe02 (HEAD -> main, origin/main) Part 3: Final commit to complete Git setup
4385dfa Part 3 Task 4: Add notes file for 4th commit
c7539aa Part 3 Task 3: Update README with description
cb0cc1a Part 3 Task 2: Initial setup with README and gitignore

Explanation:
I created an empty repository on GitHub and connected it to my local repository using the SSH URL. 
I pushed my main branch to GitHub and verified the remote and commit history. I made sure there 
are at least four commits in the history by adding a final commit.

## Part 2, Task 1

Commands:
```
mkdir -p ~/assignment/linux/data/reports
mkdir -p ~/assignment/linux/data/archive
ls -R ~/assignment/linux
```

Output:
/home/sumaika/assignment/linux:
data

/home/sumaika/assignment/linux/data:
archive  reports

/home/sumaika/assignment/linux/data/archive:

/home/sumaika/assignment/linux/data/reports:

Explanation:
I used the `mkdir -p` command to create the nested directory structure. 
The `-p` flag creates parent directories if they do not exist. Then, I
 used the `ls -R` command to verify the structure recursively.

## Part 2, Task 2

Commands:
```
cd ~/assignment/linux
touch report.txt run.sh
chmod 640 report.txt
chmod 754 run.sh
ls -l
```

Screenshot:
![Part 2 Task 2](screenshots/p2t2.png)

Output:
total 4
drwxr-xr-x 4 sumaika sumaika 4096 Nov 26 22:19 data
-rw-r----- 1 sumaika sumaika    0 Nov 26 22:20 report.txt
-rwxr-xr-- 1 sumaika sumaika    0 Nov 26 22:20 run.sh

Explanation:
I created two files, report.txt and run.sh. I used the numeric form of chmod to set their permissions. 
For report.txt, I used 640: The owner (6) has read and write, the group (4) has read only, and others (0) have no permissions.
For run.sh, I used 754: The owner (7) has read, write, and execute, the group (5) has read and execute, and others (4) have read only.

## Part 2, Task 3

Commands:
```
printf 'INFO start\nERROR disk full\nINFO user login\nWARN slow response\nERROR timeout\nINFO user logout\nERROR disk full\nINFO backup done\nWARN memory high\nERROR timeout\nINFO restart\nERROR disk full\n' > server.log
grep "ERROR" server.log | wc -l
grep "WARN" server.log | wc -l
grep "ERROR" server.log | grep "disk"
```

Output:
5
2
ERROR disk full
ERROR disk full
ERROR disk full

Explanation:
 The first command creates a sample log file.
 The second command uses `grep` to find "ERROR" lines and pipes them to `wc -l` to count them, which gives 5.
 The third command does the same for "WARN" lines, giving 2.
 The fourth command uses two `grep` commands piped together to show only the lines that contain both "ERROR" and "disk".

## Part 2, Task 4

Commands:
```
sleep 600 &
ps
kill 2120
sleep 600 &
kill -9 2169
```

Screenshot:
![Part 2 Task 4](screenshots/p2t4.png)

Output:
[1] 2120
    PID TTY          TIME CMD
    335 pts/0    00:00:00 bash
   2120 pts/0    00:00:00 sleep
   2134 pts/0    00:00:00 ps
[1]+  Terminated                 sleep 600
[1] 2169
[1]+  Killed                     sleep 600

Explanation:
I started a background process using `sleep 600 &`. I found its PID (2120) using `ps` and 
stopped it with a plain `kill` command, which sends the SIGTERM (15) signal, allowing the
process to shut down gracefully. Then I started another process (PID 2169) and stopped it 
with `kill -9`, which sends the SIGKILL (9) signal, forcefully terminating it immediately
without cleanup. We use plain kill for normal shutdowns, and kill -9 only if a process is 
stuck or unresponsive.

## Part 2, Task 5

Commands:
```
whoami
groups
sudo apt update
```

Output:
sumaika
sumaika adm cdrom sudo dip plugdev users
Hit:1 http://archive.ubuntu.com/ubuntu resolute InRelease
Get:2 http://security.ubuntu.com/ubuntu resolute-security InRelease [137 kB]
...
99 packages can be upgraded. Run 'apt list --upgradable' to see them.

Explanation:
It is safer to use `sudo` for single commands because it only gives temporary administrator
privileges for that specific command. If we stay logged in as root, any accidental mistake 
(like deleting important system files) could destroy the whole system. With `sudo`, the system
stays protected when we are doing normal tasks.

## Part 4, Task 1

Commands:
```
git checkout -b add-notes
echo "These are my DevOps notes." >> notes.md
git add notes.md
git commit -m "Task 1: Add notes file"
echo "Adding more notes for Part 4." >> notes.md
git add notes.md
git commit -m "Task 1: Edit notes file"
git checkout main
git merge add-notes
git branch -d add-notes
git log --oneline --graph
```

Output:
Switched to a new branch 'add-notes'
[add-notes 4cf48c2] Task 1: Add notes file
 1 file changed, 1 insertion(+)
[add-notes 7232aa3] Task 1: Edit notes file
 1 file changed, 1 insertion(+)
Switched to branch 'main'
Your branch is up to date with 'origin/main'.
Updating 7a17c0c..7232aa3
Fast-forward
 notes.md | 2 ++
 1 file changed, 2 insertions(+)
Deleted branch add-notes (was 7232aa3).
 7232aa3 (HEAD -> main) Task 1: Edit notes file
 4cf48c2 Task 1: Add notes file
 7a17c0c (origin/main) Part 2: Completed Linux tasks, log analysis, process management and sudo
 bcb2e04 Part 2 Task 3 & 4: Added log analysis and process management
 282fd5e Part 2 Task 1 & 2: Added folder structure, permissions and screenshot
 87dfe02 Part 3: Final commit to complete Git setup
 4385dfa Part 3 Task 4: Add notes file for 4th commit
 c7539aa Part 3 Task 3: Update README with description
 cb0cc1a Part 3 Task 2: Initial setup with README and gitignore

Explanation:
The merge was a **fast-forward**. This happened because no new commits were made to the main branch
after I created the add-notes branch. Therefore, Git simply moved the main branch pointer forward
to include the new commits from add-notes. There was no need to create a new merge commit, which is
why the graph shows a straight line.

## Part 4, Task 2

Commands:
```
echo "Hello from main" > greeting.txt
git add greeting.txt
git commit -m "Task 2: Add greeting from main"
git checkout -b branch-a
echo "Hello from A" > greeting.txt
git add greeting.txt
git commit -m "Task 2: Update greeting from A"
git checkout main
git checkout -b branch-b
echo "Hello from B" > greeting.txt
git add greeting.txt
git commit -m "Task 2: Update greeting from B"
git checkout main
git merge branch-a
git merge branch-b
cat greeting.txt
```

Output:
Auto-merging greeting.txt
CONFLICT (content): Merge conflict in greeting.txt
Automatic merge failed; fix conflicts and then commit the result.
<<<<<<< HEAD
Hello from A
=======
Hello from B
>>>>>>> branch-b

Explanation:
When I tried to merge branch-b into main, Git reported a conflict because both branch-a and branch-b modified the exact same line in greeting.txt.

- `<<<<<<< HEAD` indicates the start of the conflicting content from the current branch (main, which has the changes from branch-a).
- `=======` is the separator between the two conflicting versions.
- `>>>>>>> branch-b` indicates the end of the conflicting content from the incoming branch (branch-b).

Git could not resolve this automatically because it does not know which version is the correct one to keep, since both changes were made on the same line. Therefore, I had to manually resolve the conflict by keeping both greetings ("Hello from A" and "Hello from B"), removing the conflict markers, and then committing the resolved file.

## Part 4, Task 3

Commands:
```
git clone https://github.com/sumaikasif/devops-assignment-1-emaz.git sumaikasif-fork
cd sumaikasif-fork
git checkout -b add-sumaikasif-tip
mkdir -p tips
nano tips/sumaikasif.md
git add tips/sumaikasif.md
git commit -m "add sumaikasif devops tips"
git remote set-url origin git@github.com:sumaikasif/devops-assignment-1-emaz.git
git push -u origin add-sumaikasif-tip
```

Output:
Enumerating objects: 5, done.
Counting objects: 100% (5/5), done.
Delta compression using up to 8 threads
Compressing objects: 100% (3/3), done.
Writing objects: 100% (4/4), 466 bytes | 233.00 KiB/s, done.
Total 4 (delta 1), reused 0 (delta 0), pack-reused 0
remote: Resolving deltas: 100% (1/1), completed with 1 local object.
remote: 
remote: Create a pull request for 'add-sumaikasif-tip' on GitHub by visiting:
remote:      https://github.com/sumaikasif/devops-assignment-1-emaz/pull/new/add-sumaikasif-tip
remote: 
To github.com:sumaikasif/devops-assignment-1-emaz.git
 * [new branch]      add-sumaikasif-tip -> add-sumaikasif-tip
branch 'add-sumaikasif-tip' set up to track 'origin/add-sumaikasif-tip'.

Explanation:
I forked my partner EmazAliKhan's repository, cloned it, created a branch `add-sumaikasif-tip`, and added a tips file. After fixing an authentication error by switching from HTTPS to SSH, I successfully pushed the branch. I opened a Pull Request to my partner's repository, which was reviewed and merged. I also reviewed and merged my partner's PR to my repository.

**My PR to partner:** https://github.com/EmazAliKhan/devops-assignment-1/pull/3
**Partner's PR to me:** https://github.com/sumaikasif/devops-assignment-1/pull/1

## Part 4, Task 4

Commands:
```
echo "Notes for Part 6 will be added here." >> notes.md
git add notes.md
git commit -m "Part 4 Task 4: Add Part 6 notes - Closes #2"
git push
```

Output:
[main 92c80a2] Part 4 Task 4: Add Part 6 notes - Closes #2
 1 file changed, 1 insertion(+)
(Ab git push ka jo output aaya ho woh yahan paste karein)

Explanation:
I created a GitHub Issue titled "Add Part 6 notes" with the label "documentation". To close it automatically, I made a commit with the message containing "Closes #2" and pushed it to main. GitHub automatically closed the issue when the commit was pushed.

**Issue link:** https://github.com/sumaikasif/devops-assignment-1/issues/2

## Part 5, Task 1

Commands:
```
sudo systemctl stop nginx
sudo systemctl start apache2
sudo systemctl status apache2
sudo systemctl stop apache2
sudo systemctl status apache2
sudo systemctl start apache2
sudo systemctl enable apache2
sudo systemctl is-enabled apache2
sudo journalctl -u apache2 --since today
```

Screenshot:
![Part 5 Task 1](screenshots/p5t1.png)

Output:
● apache2.service - The Apache HTTP Server
     Loaded: loaded (/usr/lib/systemd/system/apache2.service; enabled; preset: enabled)
     Active: active (running) since Wed 2026-12-02 14:02:03 PKT; 24s ago
(Yahan aap inactive (dead) aur enabled wala output bhi paste kar sakti hain)
Dec 02 14:06:42 DESKTOP-IT1JRGC systemd[1]: Stopping apache2.service - The Apache HTTP Server...
Dec 02 14:06:42 DESKTOP-IT1JRGC systemd[1]: apache2.service: Deactivated successfully.
Dec 02 14:06:42 DESKTOP-IT1JRGC systemd[1]: Stopped apache2.service - The Apache HTTP Server.
Dec 02 14:07:07 DESKTOP-IT1JRGC systemd[1]: Starting apache2.service - The Apache HTTP Server...
Dec 02 14:07:07 DESKTOP-IT1JRGC systemd[1]: Started apache2.service - The Apache HTTP Server.

Explanation:
`systemctl start` starts the Apache service immediately for the current session. `systemctl enable`
 configures the service to start automatically every time the system boots up. I installed Apache2,
 had to stop nginx because it was using port 80, and successfully verified the start, stop, and
 enable commands.

## Part 5, Task 2

Commands:
```
export APP_ENV=staging
echo $APP_ENV
printenv APP_ENV
```
Output:
staging
staging

Explanation:
I set the environment variable `APP_ENV` using the `export` command, and verified it using `echo` and `printenv`. However, when I opened a completely new terminal and ran `echo $APP_ENV`, it returned nothing. This is because `export` only creates a variable for the current terminal session. To make an environment variable permanent for all future sessions, I would need to edit the `~/.bashrc` file and add the export command there.

## Part 5, Task 3

Commands:
```
ssh-copy-id localhost
ssh localhost
echo "Hello from Sumaika" > hello-sumaika.txt
scp hello-sumaika.txt localhost:~/
cat ~/.ssh/authorized_keys
```

Output:
ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIPdcpu3zy5G3or/BURWBqY6FcBxRNiPcQLH1V4YnaSnW sumaikasif@gmail.com

Screenshot:
![Part 5 Task 3](screenshots/p5t3.png)

Explanation:
Since I did not have a partner available, I used `ssh localhost` as instructed...

## Part 6, Task 1

Commands:
```
nano scripts/sys_report.sh
chmod +x scripts/sys_report.sh
./scripts/sys_report.sh
```

Output:
System Report
-------------
Hostname: DESKTOP-IT1JRGC
Date: 2026-12-02
Current User: sumaika
Disk Usage of /:
Filesystem      Size  Used Avail Use% Mounted on
/dev/sdd       1007G  1.9G  954G   1% /

Explanation:
This script uses command substitution to store the hostname, date, and current user in variables, then prints them along with the disk usage of /. The output shows the system's hostname, today's date in YYYY-MM-DD format, the current logged-in user, and the disk space available on the root (/) partition.


## Part 6, Task 2

Commands:
```
nano scripts/backup_linux.sh
chmod +x scripts/backup_linux.sh
./scripts/backup_linux.sh
tar -tzf ~/assignment/backups/linux-*.tar.gz
mv ~/assignment/linux ~/assignment/linux_temp
./scripts/backup_linux.sh
echo $?
mv ~/assignment/linux_temp ~/assignment/linux
```

Output:
Backup successful! Created: /home/sumaika/assignment/backups/linux-2026-12-02-1508.tar.gz
linux/
linux/answers.md
linux/data/
linux/data/archive/
linux/data/reports/
linux/report.txt
linux/run.sh
Error: Source directory /home/sumaika/assignment/linux does not exist!
1

Explanation:
This script creates a timestamped backup of the linux folder. It creates the backup folder if it is missing,
and prints an error and exits with code 1 if the source folder does not exist. I successfully ran it normally
to create a backup, and then tested the error case by renaming the source folder.

## Part 6, Task 3

Commands:
```
nano scripts/site_check.sh
chmod +x scripts/site_check.sh
./scripts/site_check.sh
echo 
sudo systemctl start apache2
./scripts/site_check.sh
```

Output:
OK
0
FAIL: 000
1
OK

Explanation:
The script uses curl to fetch the HTTP status code without printing the page. It prints "OK" and
exits with 0 if the code is 200. Otherwise, it prints "FAIL" with the code and exits with 1. I
tested this by stopping Apache to simulate a failure, and it correctly returned the exit code 1. 
Then I started Apache again and it returned OK.


## Part 6, Task 4

Commands:
```
crontab -e
crontab -l
cat ~/assignment/cron.log
```

Output:
# Edit this file to introduce tasks to be run by cron.
#
# (Yahan aapne jo lamba output bheja hai woh paste kar sakti hain, ya sirf aakhri line)
*/2 * * * * /home/sumaika/devops-assignment-1/scripts/site_check.sh >> /home/sumaika/assignment/cron.log 2>&1

OK
OK

Explanation:
I scheduled the site_check.sh script to run every 2 minutes using crontab, appending all output and errors to ~/assignment/cron.log using absolute paths.
(a) Every day at 14:30: `30 14 * * *`
(b) Every Monday to Friday at 06:00: `0 6 * * 1-5`
