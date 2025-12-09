create index halodb.idx_mir_eudamed_ref_fsca_entity_id on
    halodb.mir_eudamed_ref_fsca (
        entity_id
    );


-- sqlcl_snapshot {"hash":"ed01317aca465919d80ce2a585d01a2e37f068a6","type":"INDEX","name":"IDX_MIR_EUDAMED_REF_FSCA_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MIR_EUDAMED_REF_FSCA_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_EUDAMED_REF_FSCA</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}