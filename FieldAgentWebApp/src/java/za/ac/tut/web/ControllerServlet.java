package za.ac.tut.web;

import java.io.IOException;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;
import javax.ejb.EJB;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import za.ac.tut.ejb.bl.FieldAgentFacadeLocal;
import za.ac.tut.entities.FieldAgent;

public class ControllerServlet extends HttpServlet {

    @EJB
    private FieldAgentFacadeLocal faf;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String op = request.getParameter("op");
        String url = "menu.jsp";

        if (op.equals("add")) {

            try {
                String agentId = request.getParameter("agentId");
                String name = request.getParameter("name");
                Integer age = Integer.parseInt(request.getParameter("age"));
                String gender = request.getParameter("gender");
                String dobStr = request.getParameter("dob");
                String maritalStatus = request.getParameter("maritalStatus");

                SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
                Date dob = sdf.parse(dobStr);

                Date createdAt = new Date();

                FieldAgent agent = new FieldAgent(agentId, name, age, gender, dob, maritalStatus, createdAt);
                faf.create(agent);

                request.setAttribute("agent", agent);
                url = "add_agent_outcome.jsp";

            } catch (Exception e) {
                request.setAttribute("error", "Failed to register field agent.");
                url = "error.jsp";
            }

        } else if (op.equals("search")) {

            String agentId = request.getParameter("agentId");
            FieldAgent agent = faf.findByAgentId(agentId);

            request.setAttribute("agent", agent);
            url = "search_agent_outcome.jsp";

        } else if (op.equals("get_all")) {

            List<FieldAgent> agents = faf.findAll();
            request.setAttribute("agents", agents);
            url = "get_all_agents_outcome.jsp";

        } else if (op.equals("edit_age")) {

            try {
                String agentId = request.getParameter("agentId");
                Integer age = Integer.parseInt(request.getParameter("age"));

                faf.updateAge(agentId, age);

                request.setAttribute("agentId", agentId);
                request.setAttribute("age", age);
                url = "edit_age_outcome.jsp";

            } catch (Exception e) {
                request.setAttribute("error", "Failed to update age.");
                url = "error.jsp";
            }

        } else if (op.equals("delete")) {

            String agentId = request.getParameter("agentId");
            faf.removeByAgentId(agentId);

            request.setAttribute("agentId", agentId);
            url = "delete_agent_outcome.jsp";

        } else if (op.equals("count")) {

            int total = faf.count();
            request.setAttribute("total", total);
            url = "count_agents_outcome.jsp";
        }

        RequestDispatcher disp = request.getRequestDispatcher(url);
        disp.forward(request, response);
    }
}