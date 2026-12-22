#!/usr/bin/env bash
# Stream resource samples into the job log while large builds run on a standard
# hosted runner. Samples survive a runner shutdown even when post-steps cannot run.
set -uo pipefail

if [ "${SOLIDCRAFT_CI_STANDARD_RUNNER:-false}" != true ]; then
  exec "$@"
fi

sample() {
  local memory disk current peak limit events
  memory=$(awk '/^MemAvailable:/ {printf "%.0f", $2 / 1024}' /proc/meminfo 2>/dev/null) || memory=unknown
  disk=$(df -Pk "${GITHUB_WORKSPACE:-.}" 2>/dev/null | awk 'NR == 2 {printf "%.0f", $4 / 1024}') || disk=unknown
  current=$(cat /sys/fs/cgroup/memory.current 2>/dev/null) || current=unknown
  peak=$(cat /sys/fs/cgroup/memory.peak 2>/dev/null) || peak=unknown
  limit=$(cat /sys/fs/cgroup/memory.max 2>/dev/null) || limit=unknown
  events=$(awk '$1 == "high" || $1 == "max" || $1 == "oom" || $1 == "oom_kill" {printf "%s=%s ", $1, $2}' /sys/fs/cgroup/memory.events 2>/dev/null) || events=unknown
  printf 'ci-resources: %s memory_available_mib=%s workspace_available_mib=%s cgroup_current_bytes=%s cgroup_peak_bytes=%s cgroup_limit_bytes=%s cgroup_events=[%s] cargo_jobs=%s sccache_limit=%s\n' \
    "$(date -u +%FT%TZ)" "${memory:-unknown}" "${disk:-unknown}" "$current" "$peak" "$limit" "${events:-unknown}" "${CARGO_BUILD_JOBS:-default}" "${SCCACHE_CACHE_SIZE:-unset}"
}

sample
(
  while sleep 30 >/dev/null 2>&1; do sample; done
) &
monitor_pid=$!
cleanup() {
  kill "$monitor_pid" 2>/dev/null || true
  wait "$monitor_pid" 2>/dev/null || true
  sample
}
trap cleanup EXIT

"$@"
