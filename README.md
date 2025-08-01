# shadow-cache-miss

An example reproduction for https://github.com/brioche-dev/brioche/issues/288

## Running

Tested with [Brioche](https://brioche.dev/) v0.1.5:

1. Clone the repo
2. Run `./run.sh`
3. Explore results under `data/outputs`, e.g: `eza --tree data/outputs`

This will run several Brioche builds using the project under `demo/` with temporary data directories under `data/`. Re-running `./run.sh` will erase and recreate the `data/` dir.

Check the comments in `run.sh` and `demo` for an explanation each step during the builds.

### Example output

```sh-session
$ ./run.sh
--- Alice ---
859755 │ [empty2]
859757 │ [foo] foo=15523
859760 │ [bar] value=15523
 0.01s ✓ Process 859760
 0.01s ✓ Process 859757
 0.02s ✓ Process 859755
 0.04s ✓ Cache     100% Fetch artifact: 722.1 KiB
Build finished, completed 11 jobs in 6.59s
Result: 799a4d753ec34ae972ca1c640279a95a8a2a0e88932b96dadb3ce7e497cacc31
Writing output
Wrote output to data/outputs/1-alice-bar2
-------------

---- Bob ----
859857 │ [empty1]
859859 │ [foo] foo=21294
859862 │ [bar] value=21294
859866 │ [baz] foo=21294 bar=21294
 0.02s ✓ Process 859866
 0.01s ✓ Process 859862
 0.01s ✓ Process 859859
 0.02s ✓ Process 859857
Build finished, completed 12 jobs in 4.72s
Result: 658a55ada4a3c4ac61274de3a6670bfcbca6c91f3db53354aa36e44fd41dc34f
Writing output
Wrote output to data/outputs/2-bob-baz
Waiting for in-progress syncs to finish...
In-progress sync waited for 0.09s and synced:
  3 recipes
  8 bakes
Syncing project...
Finished syncing 1 / 9 bakes to cache in 0.07s
Finished sync in 0.07s
-------------

--- Alice ---
 0.00s ✓ Cache     100% Fetch artifact: 6 B
Build finished, completed 1 job in 0.67s
Result: 658a55ada4a3c4ac61274de3a6670bfcbca6c91f3db53354aa36e44fd41dc34f
Writing output
Wrote output to data/outputs/3-alice-baz
-------------
859998 │ [baz] foo=15523 bar=15523
 0.02s ✓ Process 859998
Build finished, completed 1 job in 0.64s
Result: f4e770665170e853f47f9bf1e4f80e7a6b8092336bd43666b4678f696ca31d2b
Writing output
Wrote output to data/outputs/4-alice-baz2
-------------

---- Bob ----
860069 │ [empty2]
 0.01s ✓ Process 860069
Build finished, completed 1 job in 1.14s
Result: 658a55ada4a3c4ac61274de3a6670bfcbca6c91f3db53354aa36e44fd41dc34f
Writing output
Wrote output to data/outputs/5-bob-baz2
Waiting for in-progress syncs to finish...
In-progress sync waited for 0.07s and synced:
  0 recipes
  4 bakes
Syncing project...
Finished syncing 0 / 9 bakes to cache in 0.28s
Finished sync in 0.28s
-------------
```

```sh-session
$ eza --tree data/outputs
data/outputs
├── 1-alice-bar2
│   ├── 15523.txt
│   └── bar.txt -> 15523.txt
├── 2-bob-baz
│   ├── 21294.txt
│   ├── baz-bar.txt -> 21294.txt
│   └── baz-foo.txt -> 21294.txt
├── 3-alice-baz
│   ├── 21294.txt
│   ├── baz-bar.txt -> 21294.txt
│   └── baz-foo.txt -> 21294.txt
├── 4-alice-baz2
│   ├── 15523.txt
│   ├── baz-bar.txt -> 15523.txt
│   └── baz-foo.txt -> 15523.txt
└── 5-bob-baz2
    ├── 21294.txt
    ├── baz-bar.txt -> 21294.txt
    └── baz-foo.txt -> 21294.txt
```
