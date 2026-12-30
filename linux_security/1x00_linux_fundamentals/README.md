# 0. Who Dis?

This exercise prints the effective username locally and on a target machine.

## Local test

Make `0-its_me.sh` executable, then run it locally:

    chmod +x 0-its_me.sh
    ./0-its_me.sh

## Transfer and remote execution

Copy the script to the target, connect over SSH, and run it:

    scp 0-its_me.sh student@<Your_IP>:/home/student/
    ssh student@<Your_IP>
    ./0-its_me.sh

Copy the flag from the remote `0-flag.txt`, then download that file locally:

    scp student@<Your_IP>:/home/student/0-flag.txt .
