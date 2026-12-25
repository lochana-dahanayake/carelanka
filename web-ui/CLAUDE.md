# Client-side error handling

`transport.ts` owns a response interceptor that toasts every failure. **A page
never handles an HTTP status code.**

- **401** — session gone, re-authenticate.
- **403** — toast the server's message. It means the UI offered an action the
  user's permissions forbid: a UI bug, not a normal path.
- **4xx/5xx** — toast the server's message **as-is**; never re-word it in a page.
- **Queries do not retry.** The toast already fired. Lists render "Try again"
  instead of an empty table.
- **Successes are the page's job** — there is no interceptor signal for them.
- **A rejected fetch has no `Response`** and never reaches the interceptor.
  Handle it explicitly, or a page that swallows it leaves the user believing a
  write succeeded.
