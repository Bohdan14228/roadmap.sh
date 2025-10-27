# roadmap.sh

This project displays **CPU**, **memory**, and **disk usage** using a Bash script.  
Project page: [https://roadmap.sh/projects/server-stats](https://roadmap.sh/projects/server-stats)

---

## 🚀 How to Run

```bash
# Clone the repository
git clone https://github.com/Bohdan14228/roadmap.sh

# Go to the project directory
cd roadmap.sh

# (Optional) Allow reading auth.log for the last test
sudo chmod o+r /var/log/auth.log

# Make the script executable
chmod 774 server-stats.sh

# Run the script
./server-stats.sh
