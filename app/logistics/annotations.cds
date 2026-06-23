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

