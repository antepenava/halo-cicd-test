create index halodb.idx_mir_dev_nb_cert_num_delete_log_entity_id on
    halodb.mir_dev_nb_cert_num_delete_log (
        entity_id
    );


-- sqlcl_snapshot {"hash":"2264188a0af2e3fc27403a663395a26bd6139897","type":"INDEX","name":"IDX_MIR_DEV_NB_CERT_NUM_DELETE_LOG_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MIR_DEV_NB_CERT_NUM_DELETE_LOG_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_DEV_NB_CERT_NUM_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}