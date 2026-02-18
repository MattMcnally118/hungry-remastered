# Hungry?

> An AI-powered restaurant recommendation app for Cape Town — tell it your mood, budget, and who you're with, and it finds your perfect spot.

---

## Overview

Hungry? is a full-stack Rails application that uses OpenAI's GPT-4o and vector embeddings to match users with restaurants based on their preferences in natural conversation. Instead of scrolling through lists, users answer a few questions and receive a tailored recommendation with an explanation of why that restaurant fits their needs.

Built as a capstone project at Le Wagon Cape Town.

---

## Features

- **AI Recommendation Engine** — Sends user preferences to GPT-4o, which selects and explains the best-matching restaurant from the database
- **Vector Similarity Search** — Restaurants and user queries are embedded using OpenAI's `text-embedding-3-small` model; cosine similarity via the `neighbor` gem provides semantic matching
- **User Authentication** — Devise-powered sign up, login, and session management
- **Reviews & Ratings** — Authenticated users can leave star ratings and photo reviews for restaurants
- **Bookmarks / Saved Picks** — Save recommended restaurants to a personal profile
- **Interactive Maps** — Restaurant locations rendered with Mapbox
- **PWA Support** — Web app manifest and iOS meta tags for add-to-home-screen support
- **Responsive Design** — Mobile-first layout using Bootstrap 5

---

## Tech Stack

| Layer | Technology |
|---|---|
| Framework | Ruby on Rails 7.1 |
| Database | PostgreSQL + pgvector extension |
| AI / LLM | OpenAI GPT-4o (recommendations) |
| Embeddings | OpenAI text-embedding-3-small |
| Vector search | `neighbor` gem (cosine similarity) |
| Authentication | Devise |
| Frontend | Stimulus.js, Turbo, Bootstrap 5 |
| Maps | Mapbox GL JS + Geocoder |
| Image storage | Cloudinary + Active Storage |
| Deployment | (Render / Heroku) |

---

## Architecture

```
User submits preferences (budget, mood, cuisine, party size, dietary needs)
        ↓
Rails creates a Question record and calls OpenAI GPT-4o
        ↓
GPT-4o selects a restaurant from the database and returns a JSON response
        ↓
The recommended restaurant and AI reasoning are saved to the database
        ↓
User sees the recommendation with an explanation, map, and action buttons
        ↓
User can save the restaurant (Booking) or leave a Review
```

---

## Getting Started

### Prerequisites

- Ruby 3.3+
- PostgreSQL with the `pgvector` extension
- Node.js (for asset compilation)
- An OpenAI API key
- A Mapbox access token
- A Cloudinary account (for image uploads)

### Setup

```bash
# Clone the repo
git clone https://github.com/MattMcnally118/hungry-remastered.git
cd hungry-remastered

# Install dependencies
bundle install

# Set up environment variables
cp .env.example .env
# Fill in your API keys in .env

# Create the database and run migrations
rails db:create db:migrate

# Seed restaurant data
rails db:seed

# Start the server
rails server
```

### Environment Variables

Create a `.env` file at the root with the following:

```
OPENAI_API_KEY=your_openai_api_key
MAPBOX_API_KEY=your_mapbox_token
CLOUDINARY_URL=your_cloudinary_url
DATABASE_URL=your_database_url        # production only
DOMAIN=your-domain.com                # production only
```

---

## Key Files

```
app/
├── controllers/
│   ├── questions_controller.rb   # Core AI recommendation workflow
│   └── restaurants_controller.rb
├── models/
│   ├── question.rb               # Triggers OpenAI calls, stores embeddings
│   └── restaurant.rb             # Auto-generates embeddings on create
├── javascript/controllers/
│   ├── map_controller.js         # Mapbox integration
│   ├── loader_controller.js      # Loading spinner during AI fetch
│   └── star_rating_controller.js # Interactive review stars
└── views/
    ├── questions/                # Preference form + recommendation display
    └── restaurants/              # Listings and detail pages
```

---

## Screenshots

> Coming soon — app screenshots will be added here.

---

## Author

**Matt McNally**
- GitHub: [@MattMcnally118](https://github.com/MattMcnally118)

---

## License

This project is open source and available under the [MIT License](LICENSE).
