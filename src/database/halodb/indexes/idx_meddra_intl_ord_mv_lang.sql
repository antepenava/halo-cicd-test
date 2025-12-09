create index halodb.idx_meddra_intl_ord_mv_lang on
    halodb.meddra_intl_ord (
        meddra_version,
        language_code
    );


-- sqlcl_snapshot {"hash":"cce926d7f7b5e3c8a081007eed0c5e72e4cf4394","type":"INDEX","name":"IDX_MEDDRA_INTL_ORD_MV_LANG","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_INTL_ORD_MV_LANG</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_INTL_ORD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MEDDRA_VERSION</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>LANGUAGE_CODE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}