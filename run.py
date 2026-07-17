"""
run.py
Entry point for System 

"""

from project import create_app


# Create Flask application instance
app = create_app()

# Run the application
if __name__ == "__main__":

    # Debug should be OFF for final submission,
    # but ON during development.
    app.run(
        # host="127.0.0.1",
        # port=5000,
        debug=False
    )