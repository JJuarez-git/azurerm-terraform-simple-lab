# Laboratorio Terraform con Azure y estado remoto
El objetivo del laboratorio es montar una infraestructura sencilla en Azure con Terraform.
Además, el estado de Terraform se guardará en una Storage Account mediante un contenedor Blob, para que el estado sea solo sea accesible por ACL. Con esto eviataremos conflictos a la hora de actualizarlo.


## Establecer env ID Suscripción Azure
```bash
export ARM_SUBSCRIPTION_ID=$(az account show --query id --output tsv)
```

## Init de ./backend
```bash
cd ./backend
terraform init 
```

## Apply de ./backend
```bash
terraform apply 
```

## Rellenar state.config
Debemos rellenar `state.config` con los *outputs* del **apply** de `./backend`.
```bash
terraform output
```

## Init de ./main
```bash
cd ../main
terraform init -backend-config="../state.config" 
```

## Apply de ./main
```bash
terraform apply 
```

## Conexión por SSH
```bash
terraform output
ssh -i ~/.ssh/id_ed25519 adminuser@<ip_publica>
```