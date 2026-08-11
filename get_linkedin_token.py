"""
LinkedIn OAuth2 Token Generator
================================
Run this script ONCE to get your LinkedIn access token and person ID.
Then add them as GitHub Secrets.

Prerequisites:
1. LinkedIn Developer App created
2. 'Share on LinkedIn' product added
3. 'Sign In with LinkedIn using OpenID Connect' product added
4. Redirect URL set to: http://localhost:8080/callback

Usage:
    python get_linkedin_token.py
"""

import http.server
import urllib.parse
import urllib.request
import json
import webbrowser

# ============ ENTER YOUR CREDENTIALS ============
CLIENT_ID = input("Enter your LinkedIn Client ID: ").strip()
CLIENT_SECRET = input("Enter your LinkedIn Client Secret: ").strip()
# =================================================

REDIRECT_URI = "http://localhost:8080/callback"
SCOPES = "openid profile w_member_social"

auth_code = None


class CallbackHandler(http.server.BaseHTTPRequestHandler):
    """Handles the OAuth callback from LinkedIn."""

    def do_GET(self):
        global auth_code
        query = urllib.parse.urlparse(self.path).query
        params = urllib.parse.parse_qs(query)

        if "code" in params:
            auth_code = params["code"][0]
            self.send_response(200)
            self.send_header("Content-Type", "text/html")
            self.end_headers()
            self.wfile.write(b"""
                <html><body style='font-family:Arial;text-align:center;padding:50px'>
                <h1>Authorization Successful!</h1>
                <p>You can close this window and return to the terminal.</p>
                </body></html>
            """)
        else:
            error = params.get("error", ["Unknown error"])[0]
            self.send_response(400)
            self.send_header("Content-Type", "text/html")
            self.end_headers()
            self.wfile.write(f"<h1>Error: {error}</h1>".encode())

    def log_message(self, format, *args):
        pass  # Suppress server logs


def get_access_token(code):
    """Exchange authorization code for access token."""
    data = urllib.parse.urlencode({
        "grant_type": "authorization_code",
        "code": code,
        "redirect_uri": REDIRECT_URI,
        "client_id": CLIENT_ID,
        "client_secret": CLIENT_SECRET,
    }).encode()

    req = urllib.request.Request(
        "https://www.linkedin.com/oauth/v2/accessToken", data=data
    )
    req.add_header("Content-Type", "application/x-www-form-urlencoded")

    resp = urllib.request.urlopen(req)
    return json.loads(resp.read().decode())


def get_person_id(access_token):
    """Get LinkedIn person ID (sub) using userinfo endpoint."""
    req = urllib.request.Request("https://api.linkedin.com/v2/userinfo")
    req.add_header("Authorization", f"Bearer {access_token}")

    resp = urllib.request.urlopen(req)
    return json.loads(resp.read().decode())


if __name__ == "__main__":
    print("=" * 60)
    print("  LinkedIn OAuth2 Token Generator")
    print("  by Krishna Yada")
    print("=" * 60)
    print()

    # Build authorization URL
    auth_url = (
        f"https://www.linkedin.com/oauth/v2/authorization?"
        f"response_type=code&"
        f"client_id={CLIENT_ID}&"
        f"redirect_uri={urllib.parse.quote(REDIRECT_URI)}&"
        f"scope={urllib.parse.quote(SCOPES)}"
    )

    # Start local server to catch the callback
    server = http.server.HTTPServer(("localhost", 8080), CallbackHandler)

    print("Opening browser for LinkedIn authorization...")
    print(f"\nIf browser doesn't open, visit this URL manually:\n")
    print(auth_url)
    print()

    # Open browser
    webbrowser.open(auth_url)

    # Wait for callback
    print("Waiting for authorization callback...")
    print("(Authorize the app in your browser)")
    print()

    while auth_code is None:
        server.handle_request()

    server.server_close()

    print("Authorization code received!")
    print("Exchanging for access token...")

    # Get tokens
    token_data = get_access_token(auth_code)

    access_token = token_data["access_token"]
    refresh_token = token_data.get("refresh_token", "N/A")
    expires_in = token_data.get("expires_in", "Unknown")

    print(f"Access token obtained! Expires in: ~{int(expires_in)//86400} days")

    # Get person ID
    print("Fetching LinkedIn Person ID...")
    user_info = get_person_id(access_token)
    person_id = user_info.get("sub", "Not found")
    name = user_info.get("name", "Unknown")

    print(f"Hello, {name}!")
    print()
    print("=" * 60)
    print("  ADD THESE AS GITHUB SECRETS")
    print("=" * 60)
    print()
    print(f"  LINKEDIN_ACCESS_TOKEN  = {access_token}")
    print(f"  LINKEDIN_PERSON_ID     = {person_id}")
    print(f"  LINKEDIN_CLIENT_ID     = {CLIENT_ID}")
    print(f"  LINKEDIN_CLIENT_SECRET = {CLIENT_SECRET}")
    print(f"  LINKEDIN_REFRESH_TOKEN = {refresh_token}")
    print()
    print("=" * 60)
    print()
    print("NEXT STEPS:")
    print("1. Go to your GitHub repo -> Settings -> Secrets -> Actions")
    print("2. Add each secret listed above")
    print("3. Also add GH_PAT (GitHub Personal Access Token with 'repo' scope)")
    print("   Create at: https://github.com/settings/tokens")
    print()
    print("4. Trigger workflow manually: Actions -> Run workflow")
    print()
    print("Done! Your bot is ready to post.")
