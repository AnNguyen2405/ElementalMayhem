[Elemental Mayhem]

A top-down shooter built with the Godot Engine, where skill is rewarded through weapon and ability combinations and a cumulative point system that carries across runs. The game communicates with a FastAPI backend over HTTP(S) requests, which persists player data, scores, and progression in a MySQL database. Backend services were later migrated to Azure.

Developed as the final project for the Programming Exercises module at Frankfurt University of Applied Sciences by a team of five.

Gameplay
Top-down combat: Move, aim, and fight through waves of enemies from an overhead perspective.
Combo damage system: Combining specific weapons, power-ups, or attack sequences yields higher damage output than using them in isolation, rewarding experimentation and smart loadout choices.
Cumulative points: Points earned in each session add up over time, feeding into long-term progression and leaderboards.
Architecture
Layer	Technology
Game client	Godot Engine ([GDScript / C#])
Client-server communication	HTTPS requests via Godot's HTTPRequest node, JSON payloads
Backend API	FastAPI (Python)
Database	MySQL
Hosting	Azure (e.g., App Service, Azure Database for MySQL)

The Godot client sends gameplay events and score updates to the REST API using HTTPRequest. The API validates requests, applies scoring logic, and stores results in MySQL. It also serves data such as player profiles and leaderboards back to the game.

Godot Client  --HTTPS/JSON-->  FastAPI  --SQL-->  MySQL
                                  (hosted on Azure)
Features
Top-down shooter gameplay built in Godot
RESTful API with automatic interactive docs (Swagger UI at /docs)
Persistent player accounts, scores, and cumulative stats
Combo-based damage calculation
Leaderboard of top players
Cloud deployment on Azure

| Name   | Role     |
|--------|----------|
| Nguyen Thanh An  | Developed the back-end structure, Azure implementation of FastAPI and MySQL server as well as database design. Combined all parts together |
| Vu Gia Bao | Develop the map design and infinite map spawning mechanism |
| Doan Ngoc Bao | Developed weapons, bullet types and power sources and their specific combination |
| Le Huy Thinh | Develop main characters, enemy types and enemy spawning mechanism |
| Tram  Dinh Khoa | Develop character skills and maintain the integrity between characters and loadouts (including weapons, bullet types, power sources and skills) |
