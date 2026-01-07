namespace my.company.hr;

using {
    cuid,
    managed,
    Country,
    Currency
} from '@sap/cds/common';

entity Employees : cuid, managed {
    @title: 'Employee Name'
    name         : String(100);

    @title: 'Email'
    email        : String;

    @title: 'Department'
    department   : String(50);

    @title: 'Salary'
    salary       : Decimal(9, 2);

    @title: 'Mobile number'
    mobileNumber : String(10);

    address      : Composition of one Address
                       on address.employee = $self;

    @title: 'Currency'
    currency     : Currency;
}

entity Address : cuid, managed {

    employee   : Association to Employees;

    @title: 'House No'
    HNo        : String;

    @title: 'Street Name'
    StreetName : String;

    @title: 'Land Mark'
    LandMark   : String;

    @title: 'City'
    City       : String;

    @title: 'District'
    District   : String;

    @title: 'Pincode'
    PinCode    : String;

    @title: 'Country'
    country    : Country;
}
