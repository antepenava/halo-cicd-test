create index halodb.idx_mir_eudamed_ref_fsca_delete_log_entity_id on
    halodb.mir_eudamed_ref_fsca_delete_log (
        entity_id
    );


-- sqlcl_snapshot {"hash":"0e558648fa28ade91cdbe9dc5245c10e833dafec","type":"INDEX","name":"IDX_MIR_EUDAMED_REF_FSCA_DELETE_LOG_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MIR_EUDAMED_REF_FSCA_DELETE_LOG_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_EUDAMED_REF_FSCA_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}