# Hosted content policy

Pull request and issue descriptions, comments and reviews come from hosting services and are shown as Markdown by [markdown.rs](../crates/gitcraft/src/app/markdown.rs). They are untrusted, so GitCraft limits what they can do:

- Raw HTML in Markdown is left out, not rendered.
- Links open only `http` and `https` addresses without a user name or password, resolved against the page they came from, and only through the system browser when clicked.
- Pictures are shown as their alternative text. GitCraft does not download images named in hosted content.
- The commit graph can load public author pictures over HTTPS. For GitHub.com repositories it sends the repository path and commit ID to GitHub and checks that the returned commit author matches. For GitLab.com or the configured GitLab server, it asks that server for the commit author through its public GraphQL API and falls back to its public user lookup only when the email domain matches the GitLab host and the account display name matches the commit author name. GitCraft accepts uploaded GitLab user pictures on that server and skips generated placeholders.
- Remote rows can load the repository owner's picture from public GitHub or GitLab metadata, accepting only uploaded pictures on the service host. Turning on the initials preference shows a GitHub or GitLab icon instead.
- Pull request, issue and comment authors use the picture URL the hosting service returns, loaded only over HTTPS from the service or its documented avatar host ([hosting.rs](../crates/gitcraft-core/src/hosting.rs)).
- GitHub no-reply addresses (`…@users.noreply.github.com`) and GitLab private commit addresses (`<id>-…@users.noreply.<host>`) use the public profile picture directly when the host is GitLab.com or the configured GitLab server. The Gravatar fallback sends a SHA-256 hash of the normalized address and asks for no default image. Without a picture, GitCraft shows initials. The app caches pictures locally for one day and missing results for 15 minutes in 1,024 replaceable slots in the application data directory. Turning on **Display author initials and generic remote icons instead of avatars** in Preferences → UI Customization skips these lookups, including the disk cache.
- Check links from CI services open only over HTTPS.
- Hosting, AI and update requests are made by the back end; hosted content can't start requests of its own.

When you change [markdown.rs](../crates/gitcraft/src/app/markdown.rs) or the hosting views, keep its `only_plain_web_links_open` test passing and add a case for any new kind of link or content.
