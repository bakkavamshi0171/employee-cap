using {my.company.hr as db} from '../db/schema';
using {sap} from '@sap/cds-common-content';

service EmployeeService {
    @odata.draft.enabled: true
    entity Employees        as projection on db.Employees;

    entity EmployeesAddress as projection on db.Address;

    @readonly
    entity Countries        as projection on sap.common.Countries;

    @readonly
    entity Currencies       as projection on sap.common.Currencies;

}
