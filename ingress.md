```mermaid
flowchart TD
    Client["Browser / client"]
    LB["Cloud load balancer"]
    Proxy["Ingress controller proxy"]
    API["API Service"]
    Web["Web Service"]
    APIPods["API Pods"]
    WebPods["Web Pods"]

    Client -->|HTTP request| LB
    LB --> Proxy
    Proxy -->|"/api"| API
    Proxy -->|"/"| Web
    API --> APIPods
    Web --> WebPods

    LBService["Service<br/>type: LoadBalancer"]
    LBController["Load balancer controller"]
    Ingress["Ingress<br/>host and path rules"]
    Class["IngressClass<br/>public"]
    Controller["Ingress controller"]

    LBService -. "watched by" .-> LBController
    LBController -. "creates and configures" .-> LB
    Ingress -. "ingressClassName: public" .-> Class
    Class -. "identifies" .-> Controller
    Ingress -. "watched by" .-> Controller
    Controller -. "configures" .-> Proxy
```