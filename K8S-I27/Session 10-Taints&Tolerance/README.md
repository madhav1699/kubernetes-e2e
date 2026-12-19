# Session 10
    Taints and Tolerations
    cordon, drain, uncordon

## Taints and tolerations

**Taint:** A rule applied to a node that repels Pods unless they have a matching toleration.

**Toleration:** A Pod setting that allows it to be scheduled onto a node with a matching taint. It does not guarantee that the Pod will run on that node.

Add a taint to a node:

```bash
kubectl taint nodes <node-name> dedicated=app:NoSchedule
```

Check the node's taints:

```bash
kubectl describe node <node-name>
```

Remove the taint:

```bash
kubectl taint nodes <node-name> dedicated=app:NoSchedule-
```

Allow a Pod to tolerate the matching taint by adding this under `spec`:

```yaml
tolerations:
  - key: dedicated
    operator: Equal
    value: app
    effect: NoSchedule
```

Notes:
- `NoSchedule` prevents new Pods from being scheduled on the node unless they tolerate the taint.
- `PreferNoSchedule` tells the scheduler to avoid the node when possible.
- `NoExecute` also evicts running Pods that do not tolerate the taint.
- A toleration permits a Pod onto a tainted node; it does not force the Pod to run there. Use node affinity or a node selector to target a node.

## Cordon, drain, and uncordon

**Cordon:** Marks a node unschedulable so new Pods are not placed on it. Existing Pods continue running.

**Drain:** Evicts eligible Pods from a node, usually before maintenance. DaemonSet-managed Pods are not removed by the command.

**Uncordon:** Marks a node schedulable again. It does not automatically move Pods back onto the node.

Check node names, then cordon and drain the node before maintenance:

```bash
kubectl get nodes
kubectl cordon <node-name>
kubectl drain <node-name> --ignore-daemonsets
```

After maintenance, allow new Pods to be scheduled on the node again:

```bash
kubectl uncordon <node-name>
```

Drain notes:
- Drain respects PodDisruptionBudgets; it can wait or fail if evictions are not allowed.
- Pods using `emptyDir` may prevent draining. Only add `--delete-emptydir-data` if you accept losing that temporary data.
- Replace `<node-name>` with the actual node name.