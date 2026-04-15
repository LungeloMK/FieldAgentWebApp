/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package za.ac.tut.ejb.bl;

import javax.ejb.Stateless;
import javax.persistence.EntityManager;
import javax.persistence.PersistenceContext;
import za.ac.tut.entities.FieldAgent;

/**
 *
 * @author CASH
 */
@Stateless
public class FieldAgentFacade extends AbstractFacade<FieldAgent> implements FieldAgentFacadeLocal {

    @PersistenceContext(unitName = "FieldAgentEJBModulePU")
    private EntityManager em;

    @Override
    protected EntityManager getEntityManager() {
        return em;
    }

    public FieldAgentFacade() {
        super(FieldAgent.class);
    }

    @Override
    public FieldAgent findByAgentId(String string) {
        throw new UnsupportedOperationException("Not supported yet."); // Generated from nbfs://nbhost/SystemFileSystem/Templates/Classes/Code/GeneratedMethodBody
    }

    @Override
    public void removeByAgentId(String agentId) {
        FieldAgent agent = findByAgentId(agentId);
        if (agent != null) {
            remove(agent);
        }
    }

    @Override
    public void updateAge(String agentId, Integer age) {
        FieldAgent agent = findByAgentId(agentId);
        if (agent != null) {
            agent.setAge(age);
            edit(agent);
        }
    }
    
}
