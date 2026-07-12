using LogisticsService as service from '../../srv/services';

annotate service.Inventory with @(
    UI.FieldGroup #GeneratedGroup : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Label : 'article_code',
                Value : article_code,
            },
            {
                $Type : 'UI.DataField',
                Value : lotNumber,
            },
            {
                $Type : 'UI.DataField',
                Value : initialQuantity,
            },
            {
                $Type : 'UI.DataField',
                Value : totalQuantity,
            },
            {
                $Type : 'UI.DataField',
                Value : reservedQuantity,
            },
            {
                $Type : 'UI.DataField',
                Value : availableQuantity,
            },
            {
                $Type : 'UI.DataField',
                Value : location,
            },
        ],
    },
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            ID : 'GeneratedFacet1',
            Label : 'General Information',
            Target : '@UI.FieldGroup#GeneratedGroup',
        },
    ],
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Label : 'article_code',
            Value : article_code,
        },
        {
            $Type : 'UI.DataField',
            Value : article.name,
        },
        {
            $Type : 'UI.DataField',
            Value : lotNumber,
        },
        {
            $Type : 'UI.DataField',
            Value : initialQuantity,
        },
        {
            $Type : 'UI.DataField',
            Value : totalQuantity,
        },
        {
            $Type : 'UI.DataField',
            Value : reservedQuantity,
        },
    ],
    UI.SelectionFields : [
        article_code,
        article.name,
        lotNumber,
    ],
);

annotate service.Inventory with {
    article @(
        Common.ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'Articles',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : article_code,
                    ValueListProperty : 'code',
                },
                {
                    $Type : 'Common.ValueListParameterDisplayOnly',
                    ValueListProperty : 'name',
                },
                {
                    $Type : 'Common.ValueListParameterDisplayOnly',
                    ValueListProperty : 'type',
                },
                {
                    $Type : 'Common.ValueListParameterDisplayOnly',
                    ValueListProperty : 'price',
                },
            ],
        },
        Common.Label : '{i18n>Articlecode}',
    )
};

annotate service.Articles with {
    name @Common.Label : '{i18n>Articlename}'
};

annotate service.Inventory with {
    lotNumber @Common.Label : '{i18n>Lotnumber}'
};

annotate service.Orders with @(
    UI.LineItem : [
        { $Type : 'UI.DataField', Value : orderNo },
        { $Type : 'UI.DataField', Value : customer_code },
        { $Type : 'UI.DataField', Value : date },
        { $Type : 'UI.DataField', Value : transStatus },
        { $Type : 'UI.DataField', Value : invStatus },
        { $Type : 'UI.DataField', Value : totalAmount }
    ],

    UI.SelectionFields : [
        orderNo,
        customer_code
    ],

   UI.FieldGroup #General : {
    Data : [
        {
            $Type : 'UI.DataField',
            Value : customer_code
        },
        {
            $Type : 'UI.DataField',
            Value : date
        },
        {
            $Type : 'UI.DataField',
            Value : transStatus
        },
        {
            $Type : 'UI.DataField',
            Value : invStatus
        },
        {
            $Type : 'UI.DataField',
            Value : totalAmount
        }
    ]
},

    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'General Information',
            Target : '@UI.FieldGroup#General'
        }
    ]
);

annotate service.Orders with @(
    Capabilities.InsertRestrictions : {
        Insertable : true
    },
    Capabilities.UpdateRestrictions : {
        Updatable : true
    },
    Capabilities.DeleteRestrictions : {
        Deletable : true
    }
);

annotate service.Orders with {
    customer @(
        Common.ValueList : {
            CollectionPath : 'Customers',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : customer_code,
                    ValueListProperty : 'code'
                },
                {
                    $Type : 'Common.ValueListParameterDisplayOnly',
                    ValueListProperty : 'name1'
                }
            ]
        }
    );
};

annotate service.OrderItems with @(
    UI.LineItem : [
        { Value : order_orderNo },
        { Value : article_code },
        { Value : quantity },
        { Value : unitPrice },
        { Value : lineTotal },
        { Value : status }
    ],

    UI.SelectionFields : [
        order_orderNo,
        article_code
    ],

    UI.FieldGroup #General : {
        Data : [
            { Value : order },
            { Value : article },
            { Value : quantity },
            { Value : unitPrice },
            { Value : lineTotal },
            { Value : status }
        ]
    },

    UI.Facets : [{
        $Type : 'UI.ReferenceFacet',
        Label : 'General Information',
        Target : '@UI.FieldGroup#General'
    }]
);
annotate service.OrderItems with {
    order @(
        Common.ValueList : {
            CollectionPath : 'Orders',
            Parameters : [{
                $Type : 'Common.ValueListParameterInOut',
                LocalDataProperty : order_orderNo,
                ValueListProperty : 'orderNo'
            }]
        }
    );
};
annotate service.OrderItems with {
    article @(
        Common.ValueList : {
            CollectionPath : 'Articles',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : article_code,
                    ValueListProperty : 'code'
                },
                {
                    $Type : 'Common.ValueListParameterDisplayOnly',
                    ValueListProperty : 'name'
                },
                {
                    $Type : 'Common.ValueListParameterDisplayOnly',
                    ValueListProperty : 'price'
                }
            ]
        }
    );
};
annotate service.OrderItems with @(
    Capabilities.InsertRestrictions : {
        Insertable : true
    },
    Capabilities.UpdateRestrictions : {
        Updatable : true
    },
    Capabilities.DeleteRestrictions : {
        Deletable : true
    }
);
annotate service.OrderItems with @(
    UI.LineItem : [
        { $Type : 'UI.DataField', Value : order_orderNo },
        { $Type : 'UI.DataField', Value : article_code },
        { $Type : 'UI.DataField', Value : quantity },
        { $Type : 'UI.DataField', Value : unitPrice },
        { $Type : 'UI.DataField', Value : lineTotal },
        { $Type : 'UI.DataField', Value : status }
    ],

    UI.SelectionFields : [
        order_orderNo,
        article_code
    ],

    UI.FieldGroup #General : {
        Data : [
            { $Type : 'UI.DataField', Value : order },
            { $Type : 'UI.DataField', Value : article },
            { $Type : 'UI.DataField', Value : quantity },
            { $Type : 'UI.DataField', Value : unitPrice },
            { $Type : 'UI.DataField', Value : lineTotal },
            { $Type : 'UI.DataField', Value : status }
        ]
    },

    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'General Information',
            Target : '@UI.FieldGroup#General'
        }
    ]
);

annotate service.OrderItems with @(
    Capabilities.InsertRestrictions : { Insertable : true },
    Capabilities.UpdateRestrictions : { Updatable : true },
    Capabilities.DeleteRestrictions : { Deletable : true }
);
annotate service.OrderItems with {

    order @(
        Common.ValueList : {
            CollectionPath : 'Orders',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : order_orderNo,
                    ValueListProperty : 'orderNo'
                }
            ]
        }
    );

    article @(
        Common.ValueList : {
            CollectionPath : 'Articles',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : article_code,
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