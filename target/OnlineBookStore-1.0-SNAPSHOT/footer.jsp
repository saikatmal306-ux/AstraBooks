<%-- 
    Document   : footer
    Created on : 2 Mar 2026, 12:09:04?am
    Author     : saikat
--%>

<%
response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate"); // HTTP 1.1
response.setHeader("Pragma", "no-cache"); // HTTP 1.0
response.setDateHeader("Expires", 0); // Proxies
%>

<footer>
    <footer class="footer">
    <div class="footer-container">

        <div class="footer-column">
            <h3>AstraBooks</h3>
            <p>Your gateway to knowledge and imagination. Discover books that inspire and transform.</p>
        </div>

        <div class="footer-column">
            <h4>Quick Links</h4>
            <ul>
                <li><a href="books">Home</a></li>
                <li><a href="bestSeller">Best Sellers</a></li>
                <li><a href="login.jsp">Login</a></li>
                <li><a href="register.jsp">Register</a></li>
               
            </ul>
        </div>

        <div class="footer-column">
            <h4>Contact</h4>
            <p>Email: support@astrabooks.com</p>
            <p>Phone: +91 9876543210</p>
        </div>

    </div>

    <div class="footer-bottom">
        <p>© 2026 AstraBooks. All rights reserved.</p>
    </div>
</footer>
</footer>

<script>
    // Navbar shadow on scroll
    window.addEventListener("scroll", function() {
        const navbar = document.querySelector(".navbar");
        if (window.scrollY > 50) {
            navbar.classList.add("scrolled");
        } else {
            navbar.classList.remove("scrolled");
        }
    });

    // Fade-in animation
    const faders = document.querySelectorAll(".fade-in");

    const observer = new IntersectionObserver(entries => {
        entries.forEach(entry => {
            if (entry.isIntersecting) {
                entry.target.classList.add("show");
            }
        });
    });

    faders.forEach(section => {
        observer.observe(section);
    });
</script>


<script>

function openModal(){
    document.getElementById("bookModal").style.display="block";
}

function closeModal(){
    document.getElementById("bookModal").style.display="none";
}

</script>




</body>
</html>
