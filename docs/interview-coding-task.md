# Coding Challenge: “Pokédex Field Assistant”
You’ve been hired by the Kanto Research Lab, a small but ambitious startup that builds tools for Pokémon field researchers.

Their current internal tool is… not great:
- No real architecture
- Copy-pasted, AI-generated code
- No tests
- Developers pushing straight to main
- …

They now want to build a new “Pokédex Field Assistant” mobile app using Flutter. The first prototype should allow researchers in the field to search for Pokémon, inspect details, and bookmark interesting specimens for later analysis.

Your task is to build this prototype in a way that a future team could realistically extend and maintain.

You have 48 hours from receiving this assignment to complete and submit it.

## Your Core Task

Build a Flutter app that:
1.	Searches Pokémon using the public PokéAPI
2.	Shows the results in a ListView with images
3.	Lets the user inspect details of a selected Pokémon

### Public APIs to Use

PokéAPI: Base URL: https://pokeapi.co/api/v2  

Useful other endpoints (you may use others if you like)

> https://pokeapi.co/api/v2/pokemon?limit=200&offset=0

-> Returns a list with name + url to the detailed Pokémon resource.  

> https://pokeapi.co/api/v2/pokemon/{name-or-id}

-> Returns full data including types, height, weight and sprite image URLs.  

> Info: The detailed Pokémon response includes sprites such as containing nice Pokémon images:
> ```
> "sprites": {
>   "front_default": "https://raw.githubusercontent.> com/PokeAPI/sprites/.../[poke-id].png",
>   ...
> }
> ```

## Functional Requirements

1. Search Screen (Required)
- The default version of this screen shows a ListView with the first 100 Pokémons.
- A search input where the user can type a Pokémon name or partial name.
- When the user submits a search: Use PokéAPI to fetch Pokémon data.
    - Populate the ListView with search results:
        - Each list item should show at least:
            - Pokémon name
            - One type (primary if multiple)
            - A thumbnail image, e.g. sprites.front_default

The UX doesn’t have to be fancy, but it should be coherent and usable.

2. Detail View (Required)

- Tapping a Pokémon in the list opens a detail screen.
- The detail screen should show:
    - At least one larger Pokémon image (can be the same sprite, but visually more prominent)
    - Basic stats: types, height, weight
    - Any additional data you find relevant in the API (abilities, base stats, etc.)

### Bonus 1: “Research Bookmarks” (Persistence)

Add the ability for researchers to bookmark Pokémon they’re interested in.
- From the search results or detail screen, allow the user to save/favorite a Pokémon.
- Persist these favorites locally using a mechanism of your choice.
- Add a separate screen called something like “Bookmarks” or “Saved Pokémon”:
    - Show the list of saved Pokémon with images.
    - Tapping one opens the same detail view

### Bonus 2 – “Weather-based Recommendations” (Two APIs)

The Kanto Research Lab wants to help researchers decide which Pokémon to look for based on the local weather.

Use a weather API like Open-Meteo (no API key required) to combine two APIs:  

Example endpoint for current weather (you can hardcode coordinates or let the user enter them)

#### Weather Feature
- Add a button like “Suggest Pokémon by Weather”.
- When tapped:
    1.	Call the weather API to get current temperature (and optionally wind speed).
    2.	Map the weather to a Pokémon type or keyword. For example:
        - Hot (> 25°C) → suggest fire-type Pokémon (e.g. filter by fire in your data)
        - …
    3.	Automatically perform a Pokémon search based on this suggestion and show results in the list.

You can decide how exactly to implement the mapping and search. We’re interested in your reasoning.

## Non-Functional Requirements

We will use this challenge to evaluate how you work as an engineer, not just whether the app “runs”. We will evaluate the following factors: 
- Architecture & Structure
- State Management
- Testability & Tests
- Way of Working (Git, PRs, Process)

## What to Submit
Please provide:
1.	A link to your Git repository.
2.	A short README including:
    - Setup & run instructions
    - Architecture overview
    - State management rationale
    - Notes on tests
    - Things you would improve with more time
3.	Any additional notes you want us to know (e.g. known issues, unsupported edge cases).

We will review your solution and then invite you to a 1-hour interview where you’ll walk us through:
- Your architecture
- Key decisions
- Trade-offs
- Possible next steps
