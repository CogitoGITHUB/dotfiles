# The phone's rules for long work (2026-10-20)

Why the OpenCode host kept dying: RAM. 5.3/7.6 GB used, swap thrashing.
The opencode processes alone take ~1.3 GB RSS (host 370 MB, serve 384 MB,
serve --service 548 MB). Every extra Racket compile (~215 MB) and every
real agent turn against 127.0.0.1:4096 pushes it over.

Rules that follow, and that the owner demanded:
- ONE heavy job at a time. No gate while a compile runs.
- Long commands run in the background with an echo marker:
  `nohup sh -c '<cmd> > /tmp/x.log 2>&1; echo "X-DONE rc=$?" >> /tmp/x.log' &`
  Never block on them, never wrap them in `timeout`, never poll.
- NEVER start a live OpenCode agent turn from a tool call. It spawns a
  provider call in the serve process and tips the host over.
- A background lane that is killed by a host restart leaves the session
  untracked: the task board forgets it. Check `git log` for what landed
  before re-dispatching.
- Nu's stdout is BLOCK-buffered when redirected to a file: an empty log
  means "still running", not "no output".

Racket 9.3 on this phone (opt/racket-full), measured today:
- `read-bytes` with a count on a socket WAITS for that many bytes. Read
  a line one byte at a time, or the reply that is already complete is
  never read.
- No `port-encoding!`, no `port-transcoder`, no `racket/semaphore`.
  Use `racket/async-channel` for a channel.
- `struct` has no setters unless `#:mutable` is asked for.
- `(tcp-addresses l #t)` answers FOUR values: "::", port, address, family.
- `(string->number s 0)` is a contract error: radix must be 2..16.
- `tcp-listener-port` does not exist; `listen-port-number?` is a
  predicate on an integer, not a way to get the port.
