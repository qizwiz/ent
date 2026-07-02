    # Use an official Common Lisp image as the base
    FROM daewok/sbcl:latest

    # Set the working directory inside the container
    WORKDIR /app

    # Copy your project files into the container
    COPY . /app

    # Install any dependencies (if you have any)
    # For now, we assume no external dependencies
    # You can modify this later if required

    # Load and run the test suite
    CMD ["sbcl", "--load", "tests/test-core.lisp"]
