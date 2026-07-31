using PurchaseService as service from '../../srv/purchase-service';


annotate service.PurchasingDocuments with @(
    UI.SelectionFields : [
        ebeln,
        bukrs,
        bsart,
        aedat,
        lifnr,
        ekorg
    ],

    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Label : 'Purchasing Document',
            Value : ebeln,
        },
        {
            $Type : 'UI.DataField',
            Label : 'Company Code',
            Value : bukrs,
        },
        {
            $Type : 'UI.DataField',
            Label : 'Document Category',
            Value : bstyp,
        },
        {
            $Type : 'UI.DataField',
            Label : 'Document Type',
            Value : bsart,
        },
        {
            $Type : 'UI.DataField',
            Label : 'Document Date',
            Value : aedat,
        },
        {
            $Type : 'UI.DataField',
            Label : 'Created By',
            Value : ernam,
        },
        {
            $Type : 'UI.DataField',
            Label : 'Vendor',
            Value : lifnr,
        },
        {
            $Type : 'UI.DataField',
            Label : 'Purchasing Org',
            Value : ekorg,
        },
        {
            $Type : 'UI.DataField',
            Label : 'Purchasing Group',
            Value : ekgrp,
        },
        {
            $Type : 'UI.DataField',
            Label : 'Currency',
            Value : waers,
        },
    ],

    UI.HeaderInfo : {
        $Type          : 'UI.HeaderInfoType',
        TypeName       : 'Purchasing Document',
        TypeNamePlural : 'Purchasing Documents',
        Title          : {
            $Type : 'UI.DataField',
            Value : ebeln,
        },
        Description    : {
            $Type : 'UI.DataField',
            Value : bsart,
        },
    },
   
    UI.HeaderFacets : [
        {
            $Type  : 'UI.ReferenceFacet',
            ID     : 'HeaderFacet',
            Target : '@UI.FieldGroup#HeaderInfo',
        },
    ],
    
    UI.FieldGroup #HeaderInfo : {
        $Type : 'UI.FieldGroupType',
        Label : 'Document Overview',
        Data  : [
            {
                $Type : 'UI.DataField',
                Label : 'Purchasing Document',
                Value : ebeln,
            },
            {
                $Type : 'UI.DataField',
                Label : 'Document Date',
                Value : aedat,
            },
            {
                $Type : 'UI.DataField',
                Label : 'Created By',
                Value : ernam,
            },
            {
                $Type : 'UI.DataField',
                Label : 'Vendor',
                Value : lifnr,
            },
            {
                $Type : 'UI.DataField',
                Label : 'Currency',
                Value : waers,
            },
        ],
    },

    UI.FieldGroup #GeneralInfo : {
        $Type : 'UI.FieldGroupType',
        Label : 'General Information',
        Data  : [
            {
                $Type : 'UI.DataField',
                Label : 'Purchasing Document',
                Value : ebeln,
            },
            {
                $Type : 'UI.DataField',
                Label : 'Company Code',
                Value : bukrs,
            },
            {
                $Type : 'UI.DataField',
                Label : 'Document Category',
                Value : bstyp,
            },
            {
                $Type : 'UI.DataField',
                Label : 'Document Type',
                Value : bsart,
            },
            {
                $Type : 'UI.DataField',
                Label : 'Document Date',
                Value : aedat,
            },
            {
                $Type : 'UI.DataField',
                Label : 'Created By',
                Value : ernam,
            },
            {
                $Type : 'UI.DataField',
                Label : 'Vendor',
                Value : lifnr,
            },
            {
                $Type : 'UI.DataField',
                Label : 'Purchasing Org',
                Value : ekorg,
            },
            {
                $Type : 'UI.DataField',
                Label : 'Purchasing Group',
                Value : ekgrp,
            },
            {
                $Type : 'UI.DataField',
                Label : 'Currency',
                Value : waers,
            },
        ],
    },
   
    UI.Facets : [
        {
            $Type  : 'UI.ReferenceFacet',
            ID     : 'GeneralInfoFacet',
            Label  : 'General Information',
            Target : '@UI.FieldGroup#GeneralInfo',
        },
        {
            $Type  : 'UI.ReferenceFacet',
            ID     : 'LineItemsFacet',
            Label  : 'Line Items',
            Target : 'items/@UI.LineItem',
        },
    ],
);


annotate service.PurchasingItems with @(
    UI.SelectionFields : [
        ebeln,
        ebelp,
        matnr,
        werks,
    ],
   
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Label : 'Purchasing Document',
            Value : ebeln,
        },
        {
            $Type : 'UI.DataField',
            Label : 'Item Number',
            Value : ebelp,
        },
        {
            $Type : 'UI.DataField',
            Label : 'Material Number',
            Value : matnr,
        },
        {
            $Type : 'UI.DataField',
            Label : 'Description',
            Value : txz01,
        },
        {
            $Type : 'UI.DataField',
            Label : 'Quantity',
            Value : menge,
        },
        {
            $Type : 'UI.DataField',
            Label : 'Unit',
            Value : meins,
        },
        {
            $Type : 'UI.DataField',
            Label : 'Net Price',
            Value : netpr,
        },
        {
            $Type : 'UI.DataField',
            Label : 'Price Unit',
            Value : peinh,
        },
        {
            $Type : 'UI.DataField',
            Label : 'Plant',
            Value : werks,
        },
        {
            $Type : 'UI.DataField',
            Label : 'Storage Location',
            Value : lgort,
        },
    ],

    UI.HeaderInfo : {
        $Type          : 'UI.HeaderInfoType',
        TypeName       : 'Line Item',
        TypeNamePlural : 'Line Items',
        Title          : {
            $Type : 'UI.DataField',
            Value : ebelp,
        },
        Description    : {
            $Type : 'UI.DataField',
            Value : txz01,
        },
    },

    UI.HeaderFacets : [
        {
            $Type  : 'UI.ReferenceFacet',
            ID     : 'ItemHeaderFacet',
            Target : '@UI.FieldGroup#ItemHeaderInfo',
        },
    ],

    UI.FieldGroup #ItemHeaderInfo : {
        $Type : 'UI.FieldGroupType',
        Label : 'Item Overview',
        Data  : [
            {
                $Type : 'UI.DataField',
                Label : 'Purchasing Document',
                Value : ebeln,
            },
            {
                $Type : 'UI.DataField',
                Label : 'Item Number',
                Value : ebelp,
            },
            {
                $Type : 'UI.DataField',
                Label : 'Material Number',
                Value : matnr,
            },
            {
                $Type : 'UI.DataField',
                Label : 'Description',
                Value : txz01,
            },
        ],
    },

    UI.FieldGroup #ItemGeneralInfo : {
        $Type : 'UI.FieldGroupType',
        Label : 'Item General Information',
        Data  : [
            {
                $Type : 'UI.DataField',
                Label : 'Purchasing Document',
                Value : ebeln,
            },
            {
                $Type : 'UI.DataField',
                Label : 'Item Number',
                Value : ebelp,
            },
            {
                $Type : 'UI.DataField',
                Label : 'Material Number',
                Value : matnr,
            },
            {
                $Type : 'UI.DataField',
                Label : 'Description',
                Value : txz01,
            },
            {
                $Type : 'UI.DataField',
                Label : 'Quantity',
                Value : menge,
            },
            {
                $Type : 'UI.DataField',
                Label : 'Unit',
                Value : meins,
            },
        ],
    },

    UI.FieldGroup #ItemPricingInfo : {
        $Type : 'UI.FieldGroupType',
        Label : 'Pricing Information',
        Data  : [
            {
                $Type : 'UI.DataField',
                Label : 'Net Price',
                Value : netpr,
            },
            {
                $Type : 'UI.DataField',
                Label : 'Price Unit',
                Value : peinh,
            },
        ],
    },

    UI.FieldGroup #ItemDeliveryInfo : {
        $Type : 'UI.FieldGroupType',
        Label : 'Delivery Information',
        Data  : [
            {
                $Type : 'UI.DataField',
                Label : 'Plant',
                Value : werks,
            },
            {
                $Type : 'UI.DataField',
                Label : 'Storage Location',
                Value : lgort,
            },
        ],
    },

    UI.Facets : [

        {
            $Type  : 'UI.ReferenceFacet',
            ID     : 'ItemGeneralFacet',
            Label  : 'General Information',
            Target : '@UI.FieldGroup#ItemGeneralInfo',
        },

        {
            $Type  : 'UI.ReferenceFacet',
            ID     : 'ItemPricingFacet',
            Label  : 'Pricing Information',
            Target : '@UI.FieldGroup#ItemPricingInfo',
        },

        {
            $Type  : 'UI.ReferenceFacet',
            ID     : 'ItemDeliveryFacet',
            Label  : 'Delivery Information',
            Target : '@UI.FieldGroup#ItemDeliveryInfo',
        },
    ],
);