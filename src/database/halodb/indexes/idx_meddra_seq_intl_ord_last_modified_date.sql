create index halodb.idx_meddra_seq_intl_ord_last_modified_date on
    halodb.meddra_seq_intl_ord (
        last_modified_date
    );


-- sqlcl_snapshot {"hash":"922c656d30ced2eb5f564431c96206e5e4d96f1b","type":"INDEX","name":"IDX_MEDDRA_SEQ_INTL_ORD_LAST_MODIFIED_DATE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_SEQ_INTL_ORD_LAST_MODIFIED_DATE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_SEQ_INTL_ORD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>LAST_MODIFIED_DATE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}