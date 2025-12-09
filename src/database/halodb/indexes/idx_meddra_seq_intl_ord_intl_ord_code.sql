create index halodb.idx_meddra_seq_intl_ord_intl_ord_code on
    halodb.meddra_seq_intl_ord (
        intl_ord_code
    );


-- sqlcl_snapshot {"hash":"1f9e4319738195571a3311529b3ac6c81f2f5449","type":"INDEX","name":"IDX_MEDDRA_SEQ_INTL_ORD_INTL_ORD_CODE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_SEQ_INTL_ORD_INTL_ORD_CODE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_SEQ_INTL_ORD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>INTL_ORD_CODE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}