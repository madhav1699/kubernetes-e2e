# Advanced Scheduling
   * NodeName
   * NodeSelector
   * NodeAffinity
   * NodeAntiaffinity
   * Taints and Tolerance

# Advanced Scheduling
    In Kubernetes, advanced scheduling means controlling where Pods run beyond the scheduler’s basic choice of any available node.

## NodeName
    `nodeName` used to schedule a Pod directly to a specific node, bypassing the scheduler. If that node does not exist or is unavailable, the Pod will not be scheduled on another node automatically. 

    If the specified node removed/had issues, the pod do not create on another nodes.
    and incase of labels being removed during pod execution state, the pods still keeps running.


## NodeSelector
    schedule Pods to nodes that have all the specified labels. If no node matches, the Pod remains Pending.

## NodeAffinity
    `nodeAffinity` controls node selection using node labels. It offers two main rule types:

- `requiredDuringSchedulingIgnoredDuringExecution`: The Pod can be scheduled only on a node that matches the rule. For an `In` expression, the node's label value must be one of the listed values. If no node matches, the Pod remains Pending.
- `preferredDuringSchedulingIgnoredDuringExecution`: The scheduler prefers matching nodes but may choose another suitable node if none match.

## NodeAntiAffinity
    Pod anti-affinity is used to keep Pods away from nodes or topology areas where selected Pods are already running. It is commonly used to spread replicas for better availability. `NotIn` is an operator that can be used in node-affinity rules; it is not the same thing as Pod anti-affinity.

## Taints and Tolerance
    A taint marks a node so that Pods without a matching toleration are kept away from it, according to the taint's effect. A toleration allows a Pod to be considered for that node, but does not guarantee that it will be scheduled there.
