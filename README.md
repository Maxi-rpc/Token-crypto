# Token-crypto

Este repositorio contiene el contrato inteligente **CryptoReal**, un token ERC20 personalizado desarrollado en Solidity. El contrato implementa funcionalidades adicionales como listas negras y pausado de transferencias, utilizando OpenZeppelin para mayor seguridad y buenas prácticas.

## Características

- **Token ERC20**: Basado en el estándar ERC20, con nombre `MaxCrypto` y símbolo `MXC`.
- **Propietario**: El contrato utiliza el patrón Ownable para gestión de permisos.
- **Lista negra**: Permite al propietario bloquear direcciones específicas para que no puedan recibir tokens.
- **Pausable**: El propietario puede pausar y reanudar todas las transferencias de tokens.
- **Función de transferencia segura**: Solo permite transferencias a cuentas que no estén en la lista negra y cuando el contrato no está pausado.

## Instalación

1. Clona el repositorio:
   ```sh
   git clone https://github.com/tu-usuario/Token-crypto.git