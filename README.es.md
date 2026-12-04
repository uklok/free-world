![Free World Logo](./logo.png?raw=true)
# [English](README.md) | [Español](README.es.md)

## Desarrollo local

Free World usa [Foundry](https://getfoundry.sh/) para los contratos
inteligentes y Scaffold-ETH 2 / Next.js para la aplicación web. Instala Node.js
18 o superior, Yarn 3.2.3 (incluido en este repositorio) y Foundry 1.10.1 o superior.

```bash
yarn install --immutable
yarn compile
yarn test
```

Ejecuta el entorno local completo en tres terminales:

```bash
yarn chain
yarn deploy
yarn start
```

`yarn chain` inicia Anvil en el puerto 8545. `yarn deploy` despliega los
registros y `FreeWorld`, y luego regenera
`packages/nextjs/contracts/deployedContracts.ts` desde los artefactos de
Foundry. La aplicación Next.js queda disponible en http://localhost:3000.

## Inspiración

La evolución de la tecnología ha sido crucial en la conformación de la historia humana. Desde la invención de la rueda, que revolucionó el transporte y la agricultura, hasta la imprenta, que democratizó el conocimiento y estimuló el Renacimiento, la tecnología ha sido repetidamente el catalizador de cambios monumentales en la sociedad. Considera el papel de la máquina de vapor en la Revolución Industrial, alterando drásticamente economías y estilos de vida, o cómo la llegada de internet ha conectado al mundo de maneras anteriormente inimaginables. Siempre ha sido sobre empujar los límites de la capacidad humana y el avance social. En el corazón de esta evolución yace un objetivo fundamental: crear un entorno armónico donde cada individuo tenga igualdad de oportunidades. Esta visión ha sido la fuerza impulsora detrás de innumerables innovaciones, pero el desafío central de lograr una verdadera armonía social sigue vigente. En esta era de crecimiento tecnológico sin precedentes, es tiempo de enfocarnos en la raíz de nuestra sociedad – la política y gobernanza – y reimaginarlas con herramientas transformadoras. "Free World" nace de esta aspiración, para aprovechar la tecnología no solo como una herramienta, sino como un catalizador para una transformación social global.

## Lo que hace

"Free World" es una plataforma basada en blockchain que revoluciona cómo se llevan a cabo los procesos democráticos y de gobernanza global. Empodera a individuos en todo el mundo para participar en la toma de decisiones, asegurando anonimato, seguridad y participación informada. Una característica clave de la plataforma es AIPAL, un asistente potenciado por IA que lleva la consciencia al proceso de votación. Antes de emitir un voto, a los usuarios se les presenta una pregunta provocativa relevante al tema de la elección. Este mecanismo asegura que los votantes estén informados y conscientes sobre sus elecciones, elevando la calidad de la participación. Los votos emitidos con entendimiento se marcan como "conscientes", permitiéndonos medir el impacto de la toma de decisiones informada en la gobernanza.

## Cómo lo construimos

"Free World" se construyó a través de un esfuerzo colaborativo, integrando varios módulos como registro y verificación de usuarios, gestión de elecciones y el módulo de votación, todo respaldado por la tecnología blockchain. El proyecto reunió experiencia en IA, blockchain, ciberseguridad y ciencia política. El uso de Solidity para contratos inteligentes, combinado con tecnologías avanzadas como Pruebas de Conocimiento Cero y IA, asegura una experiencia segura, transparente y fácil de usar. AIPAL, desarrollado con IA de vanguardia, es una parte crucial de la plataforma, guiando a los usuarios a través del proceso de votación y promoviendo la toma de decisiones consciente.

![Arquitectura de Free World | Paso 1](architecture/step_1.jpg?raw=true)
![Arquitectura de Free World | Paso 2](architecture/step_2.jpg?raw=true)
![Arquitectura de Free World | Paso 3](architecture/step_3.jpg?raw=true)
[<img width="1441" alt="image" src="https://github.com/uklok/free-world/assets/897389/7967cba9-3bcf-4cfe-90a9-966370f024a5">](https://vimeo.com/893994651)

## Desafíos a los que nos enfrentamos

Embarcarnos en este proyecto fue un viaje a territorio desconocido, especialmente porque fue mi primera incursión en web3, blockchain y desarrollo de contratos inteligentes. La curva de aprendizaje fue pronunciada, pero estuvo impulsada por la visión de aprovechar la tecnología para revolucionar la ciencia política. Abordar el escepticismo y alinear la plataforma con marcos legales diversos fueron desafíos significativos. Sin embargo, estos obstáculos se abordaron con el mismo espíritu que ha visto a la tecnología superar barreras en otros campos: con innovación y determinación.

## Logros de los que estamos orgullosos

A pesar de la falta inicial de experiencia en blockchain y desarrollo de contratos inteligentes, el progreso logrado es una fuente de inmenso orgullo. El viaje de aprendizaje en sí, junto con el plan arquitectónico trazado para "Free World", marca el comienzo de una era transformadora en la gobernanza. Este proyecto es un testimonio del poder de la perseverancia y el potencial de la tecnología para catalizar el cambio social.

## Lo que aprendimos

El hackathon fue una experiencia enriquecedora y humilde, mostrando el poder de la comunidad y el conocimiento colaborativo. Las perspectivas técnicas obtenidas de la comunidad fueron invaluables, ofreciendo una inmersión profunda en la tecnología blockchain y sus posibles aplicaciones. Esta experiencia subrayó la importancia del conocimiento interdisciplinario y el esfuerzo colectivo en impulsar la innovación.

## Lo que sigue para Free World

Este es solo el punto de partida. La visión para "Free World" es amplia e inquebrantable. El camino a seguir implica refinar la plataforma, expandir su alcance y continuar innovando para asegurar que empodere a las voces globales. El objetivo es claro: proporcionar al mundo una herramienta que no solo represente la sociedad del mañana, sino que activamente la forme, comenzando hoy. La búsqueda de esta herramienta transformadora no cesará hasta que se convierta en una realidad, sentando las bases para una sociedad global más armónica e inclusiva.

---

### Elevator pitch
Free World es más que una plataforma; es un movimiento. Es donde la tecnología se encuentra con la gobernanza para crear una sociedad global armónica. Imagina un mundo donde tu voz en la gobernanza no solo se escucha, sino que es informada, consciente e impactante. "Free World" es esta visión hecha realidad: una plataforma basada en blockchain que redefine el proceso democrático. Con AIPAL, nuestro asistente de IA, los votantes no son solo participantes; son tomadores de decisiones educados y conscientes. Esto no es solo una innovación tecnológica; es un salto hacia una sociedad donde la gobernanza es transparente, inclusiva y verdaderamente representativa. Únete a nosotros en la construcción no solo de una herramienta, sino de un movimiento hacia un mañana mejor.
