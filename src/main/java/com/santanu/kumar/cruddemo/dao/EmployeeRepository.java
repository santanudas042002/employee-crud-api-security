package com.santanu.kumar.cruddemo.dao;

import com.santanu.kumar.cruddemo.entity.Employee;
import org.springframework.data.jpa.repository.JpaRepository;

public interface EmployeeRepository extends JpaRepository<Employee, Integer> {
    // no need write any code
}
