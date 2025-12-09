create index halodb.idx_gom_dev_mfr_inv_delete_log_pk on
    halodb.gom_dev_mfr_inv_delete_log (
        gom_dev_mfr_inv_id
    );


-- sqlcl_snapshot {"hash":"2ae625c194c0512b3abb7c5d9ef6f0974e855bab","type":"INDEX","name":"IDX_GOM_DEV_MFR_INV_DELETE_LOG_PK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_DEV_MFR_INV_DELETE_LOG_PK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_DEV_MFR_INV_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>GOM_DEV_MFR_INV_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}