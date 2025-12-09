create index halodb.idx_mir_eudamed_ref_multi_dev_entity_id on
    halodb.mir_eudamed_ref_multi_dev (
        entity_id
    );


-- sqlcl_snapshot {"hash":"9a2e0bab717327ec8a987f73645e4d5eb7db1422","type":"INDEX","name":"IDX_MIR_EUDAMED_REF_MULTI_DEV_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MIR_EUDAMED_REF_MULTI_DEV_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_EUDAMED_REF_MULTI_DEV</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}