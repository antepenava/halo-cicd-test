create index halodb.idx_mir_nca_ref_fsca_entity_id on
    halodb.mir_nca_ref_fsca (
        entity_id
    );


-- sqlcl_snapshot {"hash":"1e2bf85f5d8b36e9156b02e3fafecb9edd5a700e","type":"INDEX","name":"IDX_MIR_NCA_REF_FSCA_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MIR_NCA_REF_FSCA_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_NCA_REF_FSCA</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}