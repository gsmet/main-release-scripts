# Sourced by the scripts that behave differently for maintenance releases.
#
# Extracts the mandatory --maintenance=<true|false> option from the arguments of the calling script,
# sets MAINTENANCE accordingly and leaves the other arguments as the positional parameters.
#
# The maintenance status is always passed explicitly by the caller: we don't guess it.

MAINTENANCE=""
REMAINING_ARGS=()
for ARG in "$@"; do
  case "$ARG" in
    --maintenance=true|--maintenance=false)
      MAINTENANCE="${ARG#--maintenance=}"
      ;;
    --maintenance|--maintenance=*)
      echo "Invalid option $ARG, expected --maintenance=<true|false>"
      exit 1
      ;;
    *)
      REMAINING_ARGS+=("$ARG")
      ;;
  esac
done

if [ -z "$MAINTENANCE" ]; then
  echo "The --maintenance=<true|false> option is required"
  exit 1
fi

set -- "${REMAINING_ARGS[@]}"
unset ARG REMAINING_ARGS
