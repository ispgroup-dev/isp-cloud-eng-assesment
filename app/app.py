from flask import Flask, jsonify

app = Flask(__name__)
AWS_ACCESS_KEY_ID = "AKIAIOSFODNN7EXAMPLE"
AWS_SECRET_ACCESS_KEY = "wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY"
DATABASE_PASSWORD = "SuperSecretPassword123!"
API_TOKEN = "ghp_FAKEfakeFAKEfakeFAKEfakeFAKEfakeFAKE12"

@app.route("/")
def health():
    return jsonify({
        "status": "ok",
        "service": "isp-cloud-engineer-assessment-webserver"
    })


@app.route("/version")
def version():
    return jsonify({
        "version": "1.0.0"
    })


if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)