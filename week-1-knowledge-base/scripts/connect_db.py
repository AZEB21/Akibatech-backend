
import os
import psycopg2
from dotenv import load_dotenv

# Load environment variables from .env
load_dotenv()

# Read database configuration
DB_CONFIG = {
    "dbname": os.getenv("DB_NAME"),
    "user": os.getenv("DB_USER"),
    "password": os.getenv("DB_PASSWORD"),
    "host": os.getenv("DB_HOST"),
    "port": os.getenv("DB_PORT")
}


def connect_database():
    connection = None

    try:
        # Connect to PostgreSQL
        connection = psycopg2.connect(**DB_CONFIG)

        print("Successfully connected to PostgreSQL!")

        # Create cursor
        cursor = connection.cursor()

        # Execute SQL query
        cursor.execute("""
            SELECT
                u.username,
                COUNT(d.id) AS total_documents
            FROM users u
            LEFT JOIN documents d
                ON u.id = d.user_id
            GROUP BY u.id, u.username
            ORDER BY total_documents DESC;
        """)

        # Retrieve query results
        results = cursor.fetchall()

        # Display results
        print("\nDocuments created by each user:")
        print("--------------------------------")

        for row in results:
            print(f"Username: {row[0]}, Documents: {row[1]}")

        cursor.close()

    except psycopg2.Error as error:
        print("Database error:", error)

    finally:
        if connection is not None:
            connection.close()
            print("\nDatabase connection closed.")


if __name__ == "__main__":
    connect_database()
