namespace anubhav.common;

using {Currency} from '@sap/cds/common';


type Gender      : String(1) enum {

    male = 'M';

    female = 'F';

    undisclosed = 'U';

};


type AmountT     : Decimal(10, 2) @(

    Semantics.amount.currencyCode: 'CURRENCY_CODE',

    sap.unit                     : 'CURRENCY_CODE'

);


aspect Amount : {

    CURRENCY     : Currency @(title: '{i17n>CURRENCY}');

    GROSS_AMOUNT : AmountT  @(title: '{i17n>GROSS_AMOUNT}');

    NET_AMOUNT   : AmountT  @(title: '{i17n>NET_AMOUNT}');

    TAX_AMOUNT   : AmountT  @(title: '{i17n>TAX_AMOUNT}');

}


type Guid        : String(32);

type PhoneNumber : String(30) @assert.format: '^\s*(?:\+?(\d{1,3}))?[-. (]*(\d{3})[-. )]*(\d{3})[-. ]*(\d{4})(?: *x(\d+))?\s*$';

type Email       : String(255);
