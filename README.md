# Updated superbuds README.md

Welcome to using Serverpods!
This is a fullstack server that manages server endpoints and automises many PITA's.

This is a primarily Android app, but can be used on iOS with some heavy changes.
Please consider investigating whether it would be possible to support both.

See [Get started](https://docs.serverpod.dev/get-started) to learn how to install this backend.

You will need:

- Docker (preferably just CLI, see if you can find docker-compose on your system package manager)
- Flutter
- Android Studio
- OpenSSH
- PGAdmin4

This README needs to be updated to contain information about connecting your PostgresSQL port to the cis.strath.cafe server.
This should be simple, and I've already put a request in to get access.

See Discord server for full feature list, here is a brief list

- Functional social media friend system
  - Adding friends
  - Sharing music
  - Management System
- Overall personal listening statistics
  - Monthly statistics sum up
- A Home screen widget which actively updates current friends status etc
- Showing friends current activity

## Starting the server quick guide

This will assume you have your dependencies installed and are ready to go.

- Go into `superbuds_server/` using a terminal, preferably in a new terminal window.
- Run `docker-compose up --build --detach` to start the server.
  - Alternatively, you can manage this through Docker Desktop, which is a clean GUI (weighs 1.5Gb).
  - This will start the server in the background, and you can check the logs using `docker-compose logs -f`.
- Run `dart run bin/main.dart` to start the server.
  - This starts in the foreground, if you did not open this in a separate window, you cannot run further commands.
  - Please consider running this in a new terminal window.
- Go to `superbuds_flutter/`, this is your "client" directory.
  - `superbuds_client/` is a auto-generated directory. Generally, do not touch unless you know what you are doing.
- You can now run the client, `flutter run`.
