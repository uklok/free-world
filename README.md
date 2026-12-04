![Free World Logo](./logo.png?raw=true)
# [English](README.md) | [Español](README.es.md)

## Local development

Free World uses [Foundry](https://getfoundry.sh/) for smart contracts and
Scaffold-ETH 2 / Next.js for the web application. Install Node.js 18 or newer, Yarn
3.2.3 (included in this repository), and Foundry 1.10.1 or newer.

```bash
yarn install --immutable
yarn compile
yarn test
```

Run the complete local stack in three terminals:

```bash
yarn chain
yarn deploy
yarn start
```

`yarn chain` starts Anvil on port 8545. `yarn deploy` deploys the registries
and `FreeWorld`, then regenerates
`packages/nextjs/contracts/deployedContracts.ts` from Foundry artifacts. The
Next.js application runs on http://localhost:3000.

The standard Anvil chain (`31337`) uses its well-known first development
account. Any other chain fails before deployment unless
`DEPLOYER_PRIVATE_KEY` is explicitly available in the environment:

```bash
RPC_URL=https://your-rpc.example yarn deploy
```

Populate `DEPLOYER_PRIVATE_KEY` through the shell's secret provider first.
Do not write deployment keys to repository files, deployment manifests,
command arguments, shell history, or container image layers.

## Inspiration

The evolution of technology has been pivotal in shaping human history. From the invention of the wheel, which revolutionized transportation and agriculture, to the printing press, which democratized knowledge and spurred the Renaissance, technology has repeatedly been the catalyst for monumental shifts in society. Consider the steam engine's role in the Industrial Revolution, drastically altering economies and lifestyles, or how the advent of the internet has connected the world in ways previously unimaginable. has always been about pushing the boundaries of human capability and societal advancement. At the heart of this evolution lies a fundamental goal: to create a harmonious environment where every individual has equal opportunities. This vision has been the driving force behind countless innovations, yet the core challenge of achieving true societal harmony remains. In this era of unprecedented technological growth, it's time to focus on the root of our society – politics and governance – and reimagine them with transformative tools. "Free World" is born from this aspiration, to leverage technology not just as a tool, but as a catalyst for a global societal transformation.

## What it does

"Free World" is a blockchain-based platform that revolutionizes how global governance and democratic processes are conducted. It empowers individuals worldwide to participate in decision-making, ensuring anonymity, security, and informed participation. A key feature of the platform is AIPAL, an AI-powered assistant that brings consciousness to the voting process. Before casting a vote, users are prompted with a thought-provoking question relevant to the election topic. This mechanism ensures voters are informed and mindful about their choices, elevating the quality of participation. Votes cast with understanding are marked as "conscious," allowing us to gauge the impact of informed decision-making in governance.

## How we built it

"Free World" was built through a collaborative effort, integrating various modules such as user registration and verification, election management, and the voting module, all underpinned by blockchain technology. The project brought together expertise in AI, blockchain, cybersecurity, and political science. The use of Solidity for smart contracts, combined with advanced technologies like Zero Knowledge Proofs and AI, ensures a secure, transparent, and user-friendly experience. AIPAL, developed with cutting-edge AI, is a crucial part of the platform, guiding users through the voting process and promoting conscious decision-making.

![Free World Architecture | Step 1](architecture/step_1.jpg?raw=true)
![Free World Architecture | Step 2](architecture/step_2.jpg?raw=true)
![Free World Architecture | Step 3](architecture/step_3.jpg?raw=true)
[<img width="1441" alt="image" src="https://github.com/uklok/free-world/assets/897389/7967cba9-3bcf-4cfe-90a9-966370f024a5">](https://vimeo.com/893994651)

## Challenges we ran into

Embarking on this project was a journey into uncharted territory, especially as it was my first foray into web3, blockchain, and smart contract development. The learning curve was steep, but it was driven by the vision of leveraging technology to revolutionize political science. Tackling skepticism and aligning the platform with diverse legal frameworks were significant challenges. However, these hurdles were approached with the same spirit that has seen technology overcome barriers in other fields – with innovation and determination.

## Accomplishments that we're proud of

Despite the initial lack of experience in blockchain and smart contract development, the progress made is a source of immense pride. The learning journey itself, coupled with the architectural blueprint laid out for "Free World," marks the beginning of a transformative era in governance. This project is a testament to the power of perseverance and the potential of technology to catalyze societal change.

## What we learned

The hackathon was a humbling and enriching experience, showcasing the power of community and collaborative knowledge. The technical insights gained from the community were invaluable, offering a deep dive into blockchain technology and its potential applications. This experience underscored the importance of interdisciplinary knowledge and the collective effort in driving innovation.

## What's next for Free World

This is just the starting point. The vision for "Free World" is expansive and unwavering. The journey ahead involves refining the platform, expanding its reach, and continuously innovating to ensure it empowers global voices. The goal is clear: to provide the world with a tool that not only represents the society of tomorrow but actively shapes it, starting today. The pursuit of this transformative tool will not cease until it becomes a reality, laying the foundation for a more harmonious and inclusive global society.

---

### Elevator Pitch
Free World is more than a platform; it's a movement. It's where technology meets governance to create a harmonious global society. Imagine a world where your voice in governance is not only heard but is informed, conscious, and impactful. "Free World" is this vision brought to life – a blockchain-based platform that redefines the democratic process. With AIPAL, our AI assistant, voters are not just participants; they are educated and conscious decision-makers. This isn't just a technological innovation; it's a leap towards a society where governance is transparent, inclusive, and truly representative. Join us in building not just a tool, but a movement towards a better tomorrow.