# ADR-004: Autenticación con JWT y refresh rotativo

## Decisión

El MVP usa un access token JWT de vida corta y un refresh token opaco, aleatorio y almacenado como hash en `refresh_tokens`.

- Access token: 15 minutos, firmado con HMAC, con `sub`, `role`, `branchId`, `iat`, `exp` y `jti`.
- Refresh token: 7 días, rotado en cada uso y revocado en logout.
- Contraseñas: hash con bcrypt, nunca texto plano.
- El login devuelve usuario, sucursales disponibles y el `branchId` activo.
- La selección de sucursal genera un nuevo access token con el `branchId` elegido.
- Logout revoca el refresh token actual.

## Motivo

La arquitectura ya define expiración, renovación y revocación de sesiones. La tabla `refresh_tokens` ya existe. JWT evita consultar la base en cada petición y el refresh hasheado permite revocar sesiones sin guardar tokens en claro.

## Consecuencias

- El backend valida el JWT en cada petición protegida.
- El refresh token se guarda hasheado y se compara al renovar.
- Un refresh token usado se invalida y se emite uno nuevo.
- El `branchId` del token limita las consultas a la sucursal activa.
- Un usuario con varias sucursales debe poder cambiar de sucursal sin volver a escribir la contraseña.
- La recuperación de acceso queda fuera del MVP.
