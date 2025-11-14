using {custdetails} from '../db/schema';

service Customerservice {

    @UI.HeaderInfo    : {
        TypeName      : 'Customer',
        TypeNamePlural: 'Customers',
        Title         : {Value: ID},
        Description   : {Value: NAME}
    }
    @UI.LineItem      : [
        {
            Value: ID,
            Label: 'CUSTOMER_ID'
        },
        {
            Value: NAME,
            Label: 'CUSTOMER_NAME'
        }
    ]
    @UI.Identification: [
        {
            Value: ID,
            Label: '{i18n>CUSTOMER_ID}'
        },
        {
            Value: NAME,
            Label: '{i18n>CUSTOMER_NAME}'
        },
        {
            Value: CITY,
            Label: '{i18n>CUSTOMER_CITY}'
        }
    ]

    @UI.Facets        : [
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'CUSTOMER DETAILS',
            Target: @UI.Identification
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'CUSTOMER-ORDERS',
            Target: 'to_orders/@UI.LineItem'
        }
    ]
    entity Customers  as
        projection on custdetails.Customers {
            ID,
            NAME,
            CITY,
            to_orders
        };

    @UI.HeaderInfo    : {
        TypeName      : 'ORDER',
        TypeNamePlural: 'ORDERS',
        Title         : {Value: '{ORDERID}'},
        Description   : {Value: 'STATUS : {STATUS}'}
    }
    @UI.LineItem      : [
        {
            Value: ORDERID,
            Label: 'ORDER_ID'
        },
        {
            Value: STATUS,
            Label: 'STATUS'
        }
    ]
    @UI.Identification: [
        {
            Value: ORDERID,
            Label: 'ORDER_ID'
        },
        {
            Value: CUSTOMERID,
            Label: 'CUSTOMER_ID'
        },
        {
            Value: STATUS,
            Label: 'ORDER_STATUS'
        },

    ]
    @UI.Facets        : [
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'ORDER DETAILS',
            Target: '@UI.Identification'
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'ORDER-ITEMS',
            Target: 'to_items/@UI.LineItem'
        }
    ]
    entity Orders     as
        projection on custdetails.Orders {
            ORDERID,
            CUSTOMERID,
            ID,
            STATUS,
            to_items
        };

    @UI.HeaderInfo    : {
        TypeName      : 'ITEM',
        TypeNamePlural: 'ITEMS',
        Title         : {Value: 'PRODUCT'},
        Description   : {Value: 'QUANTITY'}
    }

    @UI.LineItem      : [
        {
            Value: ID,
            Label: 'Item ID'
        },
        {
            Value: PRODUCT,
            Label: 'ORDER_PRODUCT'
        },
        {
            Value: QUANTITY,
            Label: 'QUANTITY'
        },
        {
            
            $Type: 'UI.DataFieldWithUrl',
            Value      : itemImageUrl,
            Url        :  itemImageUrl,
            Label      : 'Image',
            // TargetValue: 'image'
        }
    ]

    @UI.Identification: [
        {
            Value: ID,
            Label: 'ITEM_ID'
        },
        {
            Value: PRODUCT,
            Label: 'PRODUCT'
        },
        // { Value: QUANTITY, Label: 'QUANTITY' },
        // {Value:itemImageUrl,Label:'Image'}
    ]


    @UI.Facets        : [
        // {
        //     $Type : 'UI.ReferenceFacet',
        //     Label : 'ITEM DETAILS',
        //     Target: '@UI.Identification'
        // },
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'ITEM DETAILS',
            Target: @UI.LineItem
        },
    ]
    entity OrderItems as projection on custdetails.OrderItems;
}
