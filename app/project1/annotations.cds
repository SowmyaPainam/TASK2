using SalesService as service from '../../srv/srv';
annotate service.SalesOrders with @(
    UI.FieldGroup #GeneratedGroup : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Label : 'OrderNo',
                Value : OrderNo,
            },
            {
                $Type : 'UI.DataField',
                Label : 'CustomerName',
                Value : CustomerName,
            },
            {
                $Type : 'UI.DataField',
                Label : 'TotalAmount',
                Value : TotalAmount,
            },
            {
                $Type : 'UI.DataField',
                Label : 'Status',
                Value : Status,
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
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Order',
            ID : 'Order',
            Target : '@UI.FieldGroup#Order',
        },
    ],
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Label : 'OrderNo',
            Value : OrderNo,
        },
        {
            $Type : 'UI.DataField',
            Label : 'CustomerName',
            Value : CustomerName,
        },
        {
            $Type : 'UI.DataField',
            Label : 'TotalAmount',
            Value : TotalAmount,
        },
        {
            $Type : 'UI.DataField',
            Label : 'Status',
            Value : Status,
        },
    ],
    UI.FieldGroup #Order : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : Items.ID,
                Label : 'ID',
            },
            {
                $Type : 'UI.DataField',
                Value : Items.salesOrder_ID,
                Label : 'salesOrder_ID',
            },
            {
                $Type : 'UI.DataField',
                Value : Items.ProductName,
                Label : 'ProductName',
            },
            {
                $Type : 'UI.DataField',
                Value : Items.Quantity,
                Label : 'Quantity',
            },
            {
                $Type : 'UI.DataField',
                Value : Items.UnitPrice,
                Label : 'UnitPrice',
            },
            {
                $Type : 'UI.DataField',
                Value : Items.Currency,
                Label : 'Currency',
            },
        ],
    },
);

