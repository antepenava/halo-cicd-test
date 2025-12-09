create index halodb.idx_mir_nca_ref_multi_dev_delete_log_entity_id on
    halodb.mir_nca_ref_multi_dev_delete_log (
        entity_id
    );


-- sqlcl_snapshot {"hash":"01851610234c4d2ee7d4fe181f257b2f81d7f767","type":"INDEX","name":"IDX_MIR_NCA_REF_MULTI_DEV_DELETE_LOG_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MIR_NCA_REF_MULTI_DEV_DELETE_LOG_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_NCA_REF_MULTI_DEV_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}