create index halodb.idx_meddra_intl_ord_intl_ord_code on
    halodb.meddra_intl_ord (
        intl_ord_code
    );


-- sqlcl_snapshot {"hash":"29e6ba998c42bb316b9dcb36553391d7bff7d4a6","type":"INDEX","name":"IDX_MEDDRA_INTL_ORD_INTL_ORD_CODE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_INTL_ORD_INTL_ORD_CODE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_INTL_ORD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>INTL_ORD_CODE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}