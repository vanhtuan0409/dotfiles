function claude --wraps claude -d 'claude with GH_TOKEN from gh auth'
  echo "=== running claude wrapper with injected GH_TOKEN"
  if not set -q GH_TOKEN
    set -l token (gh auth token 2>/dev/null)
    if test $status -eq 0; and test -n "$token"
      set -fx GH_TOKEN $token
    else
      echo "claude: gh auth token failed, starting without GH_TOKEN" >&2
    end
  end

  # forked-stargazer is a bare repo with worktrees nested inside. Claude only reads
  # .claude settings from the worktree it starts in, so pass the shared settings
  # at the repo root explicitly unless --settings was given.
  set -l extra
  set -l shared_settings /home/forked-stargazer/.claude/settings.local.json
  if string match -q '/home/forked-stargazer/*' -- $PWD
    and test -f $shared_settings
    and not contains -- --settings $argv
    echo "=== using shared settings $shared_settings"
    set extra --settings $shared_settings
  end

  command claude $extra $argv
end
