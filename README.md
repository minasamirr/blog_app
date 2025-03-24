Blog API

A RESTful API for a blog application built with Ruby on Rails (API-only) that supports user authentication via JWT, CRUD operations for posts and comments, and scheduled post deletion using Sidekiq and Redis. The application uses PostgreSQL as its database and is containerized using Docker Compose.
Features

    User Authentication

        Signup and Login endpoints with JWT token issuance.

        Users have the following fields: name, email, password, image.

        Protected endpoints require a valid JWT token in the Authorization header.

    CRUD for Posts

        Each post includes a title, body, tags (as an array), and is associated with an author (the User).

        Only the post’s author can edit or delete their post.

        Posts have at least one tag.

        Posts older than 24 hours are automatically deleted by a background job.

    Comments

        Users can add comments to any post.

        Only the comment's author can update or delete their comment.

    Scheduled Deletion

        A Sidekiq worker periodically deletes posts that are older than 24 hours.

    Dockerized Infrastructure

        Uses Docker Compose to run the entire stack (Rails API, PostgreSQL, Redis, Sidekiq) with one command.

Technologies

    Backend Framework: Ruby on Rails (API-only mode)

    Database: PostgreSQL

    Authentication: JSON Web Tokens (JWT)

    Background Jobs: Sidekiq

    Cache/Message Broker: Redis

    Containerization: Docker & Docker Compose

Setup and Installation
Prerequisites

    Docker & Docker Compose installed on your machine.

    (Optional) Postman for API testing.

Running the Project

    Clone the Repository:

        git clone <repository-url>
        cd BlogApp

    Build and Start the Docker Containers:

        docker-compose up --build

This command will build the Docker images and start the following services:

    web: Rails API server

    db: PostgreSQL database

    redis: Redis server (for Sidekiq)

    sidekiq: Background job processor

Run Migrations:

    Open a new terminal and run:

        docker-compose run web bundle exec rails db:create db:migrate

    Access the API:

    The API server should now be running at http://localhost:3000.

API Endpoints
Authentication

    Signup:

        Method: POST

        URL: /signup

        Body (JSON):

    {
      "user": {
        "name": "Example User",
        "email": "example@example.com",
        "password": "secret123",
        "image": "http://example.com/avatar.png"
      }
    }

    Response: Returns a JWT token and user data.

Login:

    Method: POST

    URL: /login

    Body (JSON):

        {
          "email": "example@example.com",
          "password": "secret123"
        }

        Response: Returns a JWT token and user data.

    Logout (Optional/Dummy):

        Method: DELETE

        URL: /logout

        Note: For a stateless API, logout is typically handled client-side by discarding the token. Optionally, you can implement a dummy endpoint if needed.

Posts

    Get All Posts:

        Method: GET

        URL: /posts

        Headers: Authorization: Bearer <token>

    Get a Single Post:

        Method: GET

        URL: /posts/:id

    Create a Post:

        Method: POST

        URL: /posts

        Headers: Authorization: Bearer <token>

        Body (JSON):

    {
      "post": {
        "title": "My First Post",
        "body": "This is the content of my post.",
        "tags": ["ruby", "rails"]
      }
    }

Update a Post:

    Method: PATCH or PUT

    URL: /posts/:id

    Headers: Authorization: Bearer <token>

    Body (JSON):

        {
          "post": {
            "title": "Updated Title",
            "body": "Updated content.",
            "tags": ["ruby", "rails", "updated"]
          }
        }

    Delete a Post:

        Method: DELETE

        URL: /posts/:id

        Headers: Authorization: Bearer <token>

Comments

    Add a Comment to a Post:

        Method: POST

        URL: /posts/:post_id/comments

        Headers: Authorization: Bearer <token>

        Body (JSON):

    {
      "comment": {
        "body": "Great post!"
      }
    }

Update a Comment:

    Method: PATCH or PUT

    URL: /comments/:id

    Headers: Authorization: Bearer <token>

    Body (JSON):

        {
          "comment": {
            "body": "Updated comment text."
          }
        }

    Delete a Comment:

        Method: DELETE

        URL: /comments/:id

        Headers: Authorization: Bearer <token>

Background Job: Post Deletion

    A Sidekiq worker (PostDeletionWorker) is scheduled (using Sidekiq Scheduler) to run periodically
    and delete posts older than 24 hours.
