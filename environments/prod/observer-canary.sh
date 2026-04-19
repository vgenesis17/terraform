canary_count=$(kubectl get pods -n task-tracker-prod | grep -E 'tracker-canary-prod.*Running' | wc -l)
stable_count=$(kubectl get pods -n task-tracker-prod | grep -E 'tracker-prod.*Running' | wc -l)

kubectl get pods -n task-tracker-prod

echo "stable: ${stable_count} canary: ${canary_count}"