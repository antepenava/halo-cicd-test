create index halodb.idx_psr_batch_delete_log_entity_id on
    halodb.psr_batch_delete_log (
        entity_id
    );


-- sqlcl_snapshot {"hash":"a1a67be36d40913a38e61ae958084d2c6edaaac6","type":"INDEX","name":"IDX_PSR_BATCH_DELETE_LOG_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_PSR_BATCH_DELETE_LOG_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>PSR_BATCH_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}