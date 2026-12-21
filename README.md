### Load Test: Choose Browser or HTTP Mode

Double-click `Start-Lasttest.bat` and select **1** or **2**.

**1) Browser Test (`test.js`)**
- Launches Chromium, loads the website and its resources, scrolls, and waits.
- High CPU and RAM usage. Default: 1 concurrent browser for 30 seconds.
- Start with 1 browser on this low-performance laptop. Multiple browsers may crash.

**2) HTTP Test (`http-test.js`)**
- Sends requests directly to the entered URL using HTTP. It does not render the page or automatically load images, CSS, or JavaScript.
- Much lighter on the laptop. Default: 5 concurrent virtual users for 30 seconds.

### Test Settings

Both modes ask for the target URL, number of virtual users (VUs), and test duration.

VUs represent concurrently active virtual users, not the total number of individual people.

During the test, virtual users repeatedly send requests or revisit the website.

### Local Testing

For `localhost`, Apache/XAMPP must be running.

Example  
`http://localhost/my-website/`

**Important**

Only test websites you own or have explicit permission to test. For hosted services, check their policies or obtain permission before running load tests.
