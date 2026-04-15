# FieldAgentSystem

A small Java EE application for managing field agents.

## Repository structure

- `FieldAgentEJBModule/` — Enterprise JavaBeans (EJB) module containing the `FieldAgent` entity and facade classes for persistence.
- `FieldAgentWebApp/` — Web application module with JSP pages and a servlet controller for agent CRUD operations.

## What is included

- `FieldAgentEJBModule`:
  - JPA entity `FieldAgent`
  - `AbstractFacade` generic persistence helper
  - `FieldAgentFacade` EJB for CRUD operations
  - Local interface `FieldAgentFacadeLocal`

- `FieldAgentWebApp`:
  - `index.html` and `menu.jsp`
  - JSP input pages and outcome pages for add, edit, delete, search, and list operations
  - `ControllerServlet` to route requests
  - NetBeans build files and deployment descriptors

## How to run

1. Open the project in NetBeans or your preferred Java EE IDE.
2. Build the `FieldAgentEJBModule` first.
3. Deploy the `FieldAgentWebApp` to a compatible application server (GlassFish or Payara).
4. Access the web interface via the deployed application URL.

## Notes

- The project is designed as a NetBeans Java EE project.
- The web module depends on the EJB module for backend persistence.
- If you want, I can also improve the `FieldAgent` entity with additional fields like `name` and `age`, and wire those into the web pages.
