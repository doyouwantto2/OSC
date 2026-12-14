[[ $- == *i* ]] || return

HISTFILESIZE=100000
HISTSIZE=10000
shopt -s histappend extglob globstar checkjobs

alias systemSync='sudo nixos-rebuild switch --flake .'
alias nix-dev='nix-instantiate --eval --strict'
alias ll='ls -la'
alias la='ls -la'
alias grep='grep --color=auto'
alias cdup='cd ..'
alias cdup2='cd ../..'
alias gs='git status'
alias ga='git add'
alias gc='git commit'
alias gp='git push'
alias gl='git pull'
alias gd='git diff'
alias rm='rm -i'
alias cp='cp -i'
alias mv='mv -i'

alias docker-clean='docker system prune -f && docker volume prune -f'
alias docker-stop='docker stop $(docker ps -q) 2>/dev/null || echo "No containers running"'
alias docker-ps='docker ps -a'
alias docker-logs='docker logs -f'
alias k8s-start='minikube start --driver=docker 2>/dev/null || kind create cluster'
alias k8s-stop='minikube stop 2>/dev/null || kind delete cluster'
alias k8s-status='kubectl get pods --all-namespaces'
alias k8s-logs='kubectl logs -f'
alias k8s-shell='kubectl exec -it'
alias k8s-config='kubectl config view'
alias k8s-nodes='kubectl get nodes -o wide'
alias helm-list='helm list --all-namespaces'
alias helm-install='helm install'
alias helm-uninstall='helm uninstall'
alias helm-upgrade='helm upgrade'
alias dev-k8s-start='echo "Starting Kubernetes..." && k8s-start && echo "Cluster ready!"'
alias dev-k8s-clean='docker-stop && docker-clean'

eval "$(starship init bash)"
eval "$(fzf --bash)"
eval "$(zoxide init bash)"
eval "$(direnv hook bash)"
