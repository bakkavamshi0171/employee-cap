using EmployeeService as service from '../../srv/employee-service';


annotate service.Employees with @(

  UI.Identification : [
    { Value: name },
    { Value: email }
  ],

  UI.LineItem : [
    { Value: name },
    { Value: email },
    { Value: department },
    { Value: salary },
    { Value: mobileNumber }
  ],

  UI.FieldGroup #General : {
    $Type : 'UI.FieldGroupType',
    Data : [
      { Value: name },
      { Value: email },
      { Value: department },
      { Value: salary },
      { Value: mobileNumber },
      { Value: currency }
    ]
  },

  UI.Facets : [
    {
      $Type  : 'UI.ReferenceFacet',
      Label  : 'General Information',
      Target : '@UI.FieldGroup#General'
    },
    {
      $Type  : 'UI.ReferenceFacet',
      Label  : 'Address',
      Target : 'address/@UI.FieldGroup#AddressDetails'
    }
  ],

  Capabilities.InsertRestrictions.Insertable : true,
  Capabilities.UpdateRestrictions.Updatable  : true,
  Capabilities.DeleteRestrictions.Deletable  : true
);

annotate service.EmployeesAddress with @(

  UI.FieldGroup #AddressDetails : {
    $Type : 'UI.FieldGroupType',
    Data : [
      { Value: HNo },
      { Value: StreetName },
      { Value: LandMark },
      { Value: City },
      { Value: District },
      { Value: PinCode },
      { Value: country }
    ]
  },

  UI.Identification : [
    { Value: City }
  ],

  UI.Facets : [
    {
      $Type  : 'UI.ReferenceFacet',
      Label  : 'Address Details',
      Target : '@UI.FieldGroup#AddressDetails'
    }
  ]
);


annotate service.EmployeesAddress with {

  country @(
    Common.ValueList: {
      CollectionPath : 'Countries',
      Parameters : [
        {
          $Type : 'Common.ValueListParameterInOut',
          LocalDataProperty : country,
          ValueListProperty : 'code'
        },
        {
          $Type : 'Common.ValueListParameterDisplayOnly',
          ValueListProperty : 'name'
        }
      ]
    }
  );

};
