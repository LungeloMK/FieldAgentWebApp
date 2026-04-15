/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Interface.java to edit this template
 */
package za.ac.tut.ejb.bl;

import java.util.List;
import javax.ejb.Local;
import za.ac.tut.entities.FieldAgent;

/**
 *
 * @author CASH
 */
@Local
public interface FieldAgentFacadeLocal {

    FieldAgent findByAgentId(String agentId);

    void removeByAgentId(String agentId);

    void updateAge(String agentId, Integer age);
    
    void create(FieldAgent fieldAgent);

    void edit(FieldAgent fieldAgent);

    void remove(FieldAgent fieldAgent);

    FieldAgent find(Object id);

    List<FieldAgent> findAll();

    List<FieldAgent> findRange(int[] range);

    int count();
    
}
