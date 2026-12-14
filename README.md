# FreeCodeCamp-FullStack

Central repository for the workshop projects I complete in the freeCodeCamp Full
Stack Curriculum. Each project is kept in its own repository and included here as
a Git submodule.

## Projects

- [Celestial Bodies](projects/my-celestial-body-project) - PostgreSQL database
  project.

## Cloning

Clone this repository and all course projects with:

```bash
git clone --recurse-submodules https://github.com/Endon98/FreeCodeCamp-FullStack.git
```

If the repository is already cloned, initialize the project repositories with:

```bash
git submodule update --init --recursive
```

## Adding a project

Create or push the course project to its own GitHub repository, then add it from
the root of this repository:

```bash
git submodule add <repository-url> projects/<project-name>
git commit -m "Add <project-name> project"
```

Add the new project to the list above so it is easy to find.
