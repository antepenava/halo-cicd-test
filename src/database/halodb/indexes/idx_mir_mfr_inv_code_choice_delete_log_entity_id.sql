create index halodb.idx_mir_mfr_inv_code_choice_delete_log_entity_id on
    halodb.mir_mfr_inv_code_choice_delete_log (
        entity_id
    );


-- sqlcl_snapshot {"hash":"2ae4797b14ff282aad4d37b49a4bf4322509f0a9","type":"INDEX","name":"IDX_MIR_MFR_INV_CODE_CHOICE_DELETE_LOG_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MIR_MFR_INV_CODE_CHOICE_DELETE_LOG_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_MFR_INV_CODE_CHOICE_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}