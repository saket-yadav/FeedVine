<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8" />
<meta name="viewport" content="width=device-width, initial-scale=1.0" />
<title>Impact | Feedvine Nepal</title>

<!-- Tailwind CDN (utility fallback) -->
<script
	src="https://cdn.tailwindcss.com?plugins=forms,container-queries"></script>

<!-- Google Fonts -->
<link
	href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&family=Inter:wght@400;500;600&display=swap"
	rel="stylesheet" />
<link
	href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:wght,FILL@100..700,0..1&display=swap"
	rel="stylesheet" />

<!-- Shared Stylesheet -->
<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/Style.css">
</head>
<body class="impact-page">

	<header class="site-header">
		<div class="nav-inner">
			<!-- Logo -->
			<a href="${pageContext.request.contextPath}/home.jsp" class="logo">Feedvine</a>

			<!-- Desktop Nav -->
			<nav>
				<a href="${pageContext.request.contextPath}/Home">Home</a>
				<a href="${pageContext.request.contextPath}/About">About</a>
				<a href="${pageContext.request.contextPath}/Impact"
					class="active">Impact</a> <a href="#browse">Browse</a>
			</nav>

			<!-- CTA Buttons -->
			<div class="header-actions">
    <a href="${pageContext.request.contextPath}/login">
        <button class="btn-ghost">Sign In</button>
    </a>
    <a href="${pageContext.request.contextPath}/register">
        <button class="btn-primary">Register</button>
    </a>
</div>
		</div>
	</header>


	<main>


		<section class="impact-hero">
			<div class="container">

				<h1 class="text-display-xl text-on-background">
					Measuring our Collective <em>Growth</em>
				</h1>

				<p class="text-body-lg impact-hero__description">Every donation
					is a seed planted for a sustainable future. We track every meal,
					every donor, and every life changed through our data-driven
					logistics engine.</p>

				<!-- Quick Stats Bento -->
				<div class="stats-bento">

					<!-- Meals Saved -->
					<div class="stats-bento-card stats-bento-card--green">
						<span class="material-symbols-outlined icon">restaurant</span> <span
							class="number">124,500+</span> <span class="caption">Total
							Meals Saved</span>
					</div>

					<!-- Active Donors -->
					<div class="stats-bento-card stats-bento-card--orange">
						<span class="material-symbols-outlined icon">volunteer_activism</span>
						<span class="number">3,420</span> <span class="caption">Donors
							Active</span>
					</div>

					<!-- Shelters Supported -->
					<div class="stats-bento-card stats-bento-card--dark">
						<span class="material-symbols-outlined icon">home_work</span> <span
							class="number">185</span> <span class="caption">Shelters
							Supported</span>
					</div>

				</div>
			</div>
		</section>


		<!--  GROWTH / LOGISTICS SECTION-->
		<section class="growth-section">
			<div class="container">
				<div class="growth-grid">

					<!-- Left: Text -->
					<div>
						<h2 class="text-headline-lg" style="margin-bottom: 1.5rem;">Sustainable
							Logistics in Motion</h2>
						<p class="text-body-md text-outline">Our donation volume has
							grown by 420% since last year. By optimizing routes and reducing
							response times, we ensure that perishable goods reach their
							destination while still fresh.</p>

						<ul class="growth-checklist">
							<li><span class="material-symbols-outlined">check_circle</span>
								Average pickup time: 45 minutes</li>
							<li><span class="material-symbols-outlined">check_circle</span>
								Zero-waste fulfillment rate: 98.2%</li>
							<li><span class="material-symbols-outlined">check_circle</span>
								Verified food safety protocol in all regions</li>
						</ul>
					</div>

					<!-- Right: Chart Card -->
					<div style="position: relative;">

						<div class="chart-card">
							<!-- Card Header -->
							<div class="chart-card__header">
								<span class="text-headline-md text-on-surface">Growth
									Trend</span>
								<div class="chart-card__tabs">
									<button class="chart-tab chart-tab--active">Quarterly</button>
									<button class="chart-tab chart-tab--inactive">Annual</button>
								</div>
							</div>

							<!-- Bar Chart -->
							<div class="chart-bars">
								<div class="chart-bar"
									style="background: rgba(0, 107, 48, 0.20); height: 20%;">
									<span class="chart-tooltip">12k</span>
								</div>
								<div class="chart-bar"
									style="background: rgba(0, 107, 48, 0.40); height: 35%;">
									<span class="chart-tooltip">24k</span>
								</div>
								<div class="chart-bar"
									style="background: rgba(0, 107, 48, 0.60); height: 55%;">
									<span class="chart-tooltip">48k</span>
								</div>
								<div class="chart-bar"
									style="background: rgba(0, 107, 48, 0.80); height: 85%;">
									<span class="chart-tooltip">92k</span>
								</div>
								<div class="chart-bar"
									style="background: var(--primary); height: 100%;">
									<span class="chart-tooltip">124k</span>
								</div>
							</div>

							<!-- X-Axis Labels -->
							<div class="chart-labels">
								<span>Jan</span> <span>Mar</span> <span>Jun</span> <span>Sep</span>
								<span>Dec</span>
							</div>
						</div>

						<!-- Decorative blur accents -->
						<div class="chart-accent-1"></div>
						<div class="chart-accent-2"></div>

					</div>

				</div>
			</div>
		</section>


		<!--SUCCESS STORIES -->
		<section class="section-py">
			<div class="container">

				<!-- Header -->
				<div style="text-align: center; margin-bottom: 4rem;">
					<h2 class="text-headline-lg" style="margin-bottom: 1rem;">Stories
						of Transformation</h2>
					<p class="text-body-md text-outline">Real impact isn't just in
						the numbers; it's in the people.</p>
				</div>

				<div class="stories-grid">

					<!-- Story 1 -->
					<div class="story-card">
						<div class="story-card__image">
							<img
								src="https://lh3.googleusercontent.com/aida-public/AB6AXuCtIaUQDqdh7dd0p9NHrDOVd9OfJPPhL8kIblRdAxTQoNSBO6CFbyFh6ho48ihEotLBVJBqAojgasgcXSdwPUTLtJOM3MAhBJaCzTUvH_w3qDMNyQJEssRTUMcZgU1iQLwYmArjeNirbhO0jpK7PuCj88MttfoKh36EjAuip7ob2tLwxjLjKS1wrvwCExiiUt7eOPs-3C-3TxgxjmmCIUVFqo4_i4mMJYstycTJViEdUr5xCRloM8H2Pj1sVxHZ_HMpNA3hzCwweZa4"
								alt="Volunteer handing vegetables to an elderly resident in Kathmandu" />
							<span class="story-card__badge">Kathmandu Hub</span>
						</div>
						<div class="story-card__body">
							<h3>Reclaiming Surplus</h3>
							<p>"Before Feedvine, we were throwing away 20% of our daily
								bake. Now, those loaves feed 50 families every morning."</p>
							<div class="story-card__author">
								<div class="story-card__avatar"></div>
								<div class="story-card__author-info">
									<span class="name">Arjun Shrestha</span> <span class="title">Bakery
										Owner</span>
								</div>
							</div>
						</div>
					</div>

					<!-- Story 2 -->
					<div class="story-card">
						<div class="story-card__image">
							<img
								src="https://lh3.googleusercontent.com/aida-public/AB6AXuC_dsRvXEIpJsE9wjGEFNBxVAyZ1urD4djQzynEPENnK8y_Kg5HfFnZcoJXPj7nXlJNoQYBWYSUY1cXl0kQUPgUbFHkOWLY8ZBNOwkmS04pDAgokBqSkMzU_1oFIL3v4s0yrUi1Y5MGDC0Pk9CbMfxGnNjz8iqw4x9nDqMtcE9IJizoY3FkGCsyrroO9RI-LOY5TL798EaM8pwtD8TyYNy2rC_bYxkq2cS9_8qbzKdwfWbQZcBi3yB8KgvXrTREVxdkORjcaTaZlD1Z"
								alt="Community kitchen with volunteers in green aprons" />
							<span class="story-card__badge">Pokhara Shelter</span>
						</div>
						<div class="story-card__body">
							<h3>Shelter Stability</h3>
							<p>"Consistent food delivery has allowed us to redirect our
								budget toward education and vocational training for our
								residents."</p>
							<div class="story-card__author">
								<div class="story-card__avatar"></div>
								<div class="story-card__author-info">
									<span class="name">Maya Tamang</span> <span class="title">Director,
										Hope Home</span>
								</div>
							</div>
						</div>
					</div>

					<!-- Story 3 -->
					<div class="story-card">
						<div class="story-card__image">
							<img
								src="https://lh3.googleusercontent.com/aida-public/AB6AXuAoU9l4uS55VeIBC7xg2Cbq9SlfGXk2_h_sr8nVcT_CMH1D1t7OuALTZxkyko4WNw-snxhgIU_-4sf7rTXcgtT4d3hdPA4okRR5LVOzaSXkpr8rBbnPhqJ8SjCunl1JS8zel9YTrRDWpDUcGKo8dL9nmfaXdKABTc32U1KBjKw2eRnE4C1Vp789H39DywrUvzDi7RSnEFk8Z8ZJ74NRHdHBT5iaJ15HrCy0rmQOAed2gEu9ERH6T-R92M7-xmSPBjKXXq1ATe_MbLOc"
								alt="Digital logistics map with green transit routes across Nepal" />
							<span class="story-card__badge">Lalitpur Hub</span>
						</div>
						<div class="story-card__body">
							<h3>The Speed of Care</h3>
							<p>"Our dash alerts us immediately when a donor has surplus.
								We often get the food to the shelter in under 30 minutes."</p>
							<div class="story-card__author">
								<div class="story-card__avatar"></div>
								<div class="story-card__author-info">
									<span class="name">Rajesh Gurung</span> <span class="title">Feedvine
										Courier</span>
								</div>
							</div>
						</div>
					</div>

				</div>
			</div>
		</section>


		<!--  DONATION PROGRESS SECTION-->
		<section style="margin-bottom: 6rem;">
			<div class="donation-progress-wrapper">
				<div class="donation-progress-card">

					<!-- Content -->
					<div style="position: relative; z-index: 10;">
						<h2>Winter Rescue Goal</h2>
						<p>We are aiming to provide 50,000 extra meals this winter to
							remote mountain communities. Your donation helps fund the
							logistics.</p>

						<!-- Progress Bar -->
						<div class="progress-bar-track">
							<div class="progress-bar-fill"></div>
						</div>

						<div class="progress-labels">
							<span>36,000 Meals Delivered</span> <span>Goal: 50,000</span>
						</div>

						<a href="#" class="btn-round-white"> Join the Rescue <span
							class="material-symbols-outlined" style="font-size: 1rem;">arrow_forward</span>
						</a>
					</div>

					<!-- Decorative circles -->
					<div class="progress-deco-1"></div>
					<div class="progress-deco-2"></div>

				</div>
			</div>
		</section>

	</main>


	<!-- IMPACT PAGE FOOTER (light variant matching UI) -->
	<footer class="impact-footer">
		<div class="impact-footer__grid">

			<!-- Brand -->
			<div class="impact-footer__brand">
				<div class="impact-footer__logo">
					<span class="material-symbols-outlined">eco</span> <span>Feedvine</span>
				</div>
				<p>Nourishing our communities together through smart logistics
					and heartfelt donation.</p>
			</div>

			<!-- Platform -->
			<div class="impact-footer__col">
				<h4>Platform</h4>
				<ul>
					<li><a href="#">Browse Food</a></li>
					<li><a href="#">Donate Excess</a></li>
					<li><a href="#">Partner Hub</a></li>
				</ul>
			</div>

			<!-- Organization -->
			<div class="impact-footer__col">
				<h4>Organization</h4>
				<ul>
					<li><a href="#">Our Mission</a></li>
					<li><a href="#">Privacy Policy</a></li>
					<li><a href="#">Terms of Service</a></li>
				</ul>
			</div>

			<!-- Support -->
			<div class="impact-footer__col">
				<h4>Support</h4>
				<ul>
					<li><a href="#">Contact Support</a></li>
					<li><a href="#">Help Center</a></li>
					<li><a href="#">Report Issue</a></li>
				</ul>
			</div>

		</div>

		<div class="impact-footer__bottom">
			<p>&copy; 2024 Feedvine Nepal. Nourishing our communities
				together.</p>
		</div>
	</footer>


	<!--  MOBILE BOTTOM NAV (impact page specific)-->
	<nav class="mobile-bottom-nav" aria-label="Mobile navigation">
		<a href="${pageContext.request.contextPath}/home.jsp"
			aria-label="Home"> <span class="material-symbols-outlined">home</span>
			<span class="nav-label">Home</span>
		</a> <a href="#browse" aria-label="Browse"> <span
			class="material-symbols-outlined">search</span> <span
			class="nav-label">Browse</span>
		</a> <a href="${pageContext.request.contextPath}/impact.jsp"
			class="active-nav" aria-label="Impact"> <span
			class="material-symbols-outlined"
			style="font-variation-settings: 'FILL' 1;">leaderboard</span> <span
			class="nav-label">Impact</span>
		</a> <a href="#profile" aria-label="Profile"> <span
			class="material-symbols-outlined">person</span> <span
			class="nav-label">Profile</span>
		</a>
	</nav>

</body>
</html>
