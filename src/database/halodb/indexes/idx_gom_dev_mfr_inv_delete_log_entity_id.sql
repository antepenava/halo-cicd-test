create index halodb.idx_gom_dev_mfr_inv_delete_log_entity_id on
    halodb.gom_dev_mfr_inv_delete_log (
        entity_id
    );


-- sqlcl_snapshot {"hash":"1a6e467ea6d5c3661369f32103df4bea611df56b","type":"INDEX","name":"IDX_GOM_DEV_MFR_INV_DELETE_LOG_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_DEV_MFR_INV_DELETE_LOG_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_DEV_MFR_INV_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}